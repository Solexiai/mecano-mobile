// ---------------------------------------------------------------------------
// FirebaseAuthProvider — état d'authentification RÉEL basé sur Firebase Auth.
//
// SÉCURITÉ :
// - Les rôles exposés ici (`roles`, `isAdminOrAbove`, `isSuperAdmin`) sont
//   lus EXCLUSIVEMENT depuis les Firebase Auth Custom Claims (via
//   `getIdTokenResult()`), jamais depuis un champ Firestore ou un état
//   local. Un claim ne peut être modifié que côté serveur (Cloud Function
//   `setUserRole`, ou le script one-shot de bootstrap initial).
// - Ce provider ne sert QUE de source de vérité pour l'AFFICHAGE côté
//   client (show/hide UI). Toute action sensible reste re-validée
//   serverside par les Firestore Security Rules et/ou les Cloud Functions.
// - Ne fonctionne que si le backend Firebase est réellement configuré
//   (voir BackendBootstrap) : sinon, reste inerte et retourne des erreurs
//   explicites plutôt que de planter l'application.
// ---------------------------------------------------------------------------

import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:flutter/material.dart';

import '../models/enums.dart';
import '../services/acquisition/acquisition_tracker.dart';
import '../services/funnel/funnel_analytics.dart';

class FirebaseAuthProvider extends ChangeNotifier {
  final bool _backendConfigured;
  StreamSubscription<fb.User?>? _authSub;

  fb.User? _user;
  List<PlatformRole> _roles = [];
  bool _isLoading = false;
  String? _lastError;
  bool _claimsLoaded = false;
  bool _claimsFetchFailed = false;

  FirebaseAuthProvider({required bool backendConfigured})
    : _backendConfigured = backendConfigured {
    if (_backendConfigured) {
      _authSub = fb.FirebaseAuth.instance.authStateChanges().listen(
        _onAuthChanged,
      );
    }
  }

  // ---------------------------------------------------------------------
  // Seam de test (Phase 7, Bloc B, MIS-C-09) — `fb.User` est une classe
  // opaque du SDK Firebase Auth qu'on ne peut pas construire manuellement
  // sans initialiser un vrai projet Firebase (ou un package de mocks non
  // installé dans ce projet). Ce flag permet aux widget tests de simuler
  // un état "connecté" pour tester le contenu protégé d'un écran (ex:
  // `DeliveryRequestFlowScreen`) SANS dépendre de Firebase réel. `@visibleForTesting`
  // documente l'intention : ne JAMAIS positionner ce champ en dehors de
  // `test/`. `user` reste `null` dans ce mode (seul `isSignedIn` est
  // affecté) — les écrans qui lisent `auth.user!.uid` doivent donc être
  // testés séparément ou tolérer `null` dans ce mode spécifique.
  // ---------------------------------------------------------------------
  @visibleForTesting
  bool debugForceSignedIn = false;
  @visibleForTesting
  String? debugForceUid;
  @visibleForTesting
  String? debugForceDisplayName;
  @visibleForTesting
  String? debugForceEmail;

  /// Seam de test (Phase 7, Bloc E) — permet à un widget test de simuler un
  /// jeu de rôles/claims effectifs (ex: `[PlatformRole.admin]`) SANS
  /// dépendre d'un vrai token Firebase Auth. `null` = comportement normal
  /// (utiliser les claims réellement chargés dans `_roles`). Ne JAMAIS
  /// positionner ce champ en dehors de `test/` — comme les autres seams
  /// `debugForce*`, il n'a aucun effet sur l'autorisation SERVEUR (Cloud
  /// Functions / Security Rules), qui reste la seule autorité réelle ; il
  /// ne pilote que l'affichage côté client dans les tests.
  @visibleForTesting
  List<PlatformRole>? debugForceRoles;

  /// Seams de test (Phase 7, Bloc E) — permettent de simuler précisément les
  /// états `claimsLoaded`/`claimsFetchFailed` consommés par `AdminAuthGate`
  /// (écran de chargement, écran "réessayer" en cas d'échec réseau des
  /// claims) sans dépendre d'un vrai cycle Firebase Auth. `null` =
  /// comportement normal (valeur réelle `_claimsLoaded`/`_claimsFetchFailed`).
  @visibleForTesting
  bool? debugForceClaimsLoaded;
  @visibleForTesting
  bool? debugForceClaimsFetchFailed;

  /// Le compte connecté. Une session invitée (voir [isGuest]) n'est PAS un
  /// compte : partout dans l'app, sauf dans la demande de livraison, elle se
  /// comporte comme un visiteur non connecté.
  fb.User? get user => _account;
  fb.User? get _account => (_user?.isAnonymous ?? false) ? null : _user;
  bool get isSignedIn => _account != null || debugForceSignedIn;

  /// Prix avec le courriel seulement (2026-11-26) : session Firebase anonyme
  /// ouverte en arrière-plan par la demande de livraison. Elle permet de
  /// calculer un prix et d'envoyer des photos sans mot de passe ; elle ne
  /// donne accès à aucun espace client. Elle devient un vrai compte, avec le
  /// même identifiant, quand le client choisit son mot de passe
  /// ([upgradeGuestAccount]).
  bool get isGuest => (_user?.isAnonymous ?? false) || debugForceGuest;

  /// Seam de test : simule une session invitée dont l'identifiant est
  /// `debugForceUid` (avec `debugForceSignedIn == false`).
  @visibleForTesting
  bool debugForceGuest = false;

  /// Identifiant utilisé par la demande de livraison : le compte connecté,
  /// sinon la session invitée. Ne jamais s'en servir pour ouvrir un espace
  /// client : utiliser [effectiveUid].
  String? get bookingUid => _user?.uid ?? debugForceUid;

  /// Identifiant client effectif : l'uid Firebase réel si connecté, sinon
  /// (uniquement en test, `debugForceSignedIn == true`) l'uid simulé. Les
  /// écrans qui ont besoin de l'identité du client courant doivent utiliser
  /// ce getter plutôt que `user!.uid` directement, pour rester testables
  /// sans dépendance à un vrai utilisateur Firebase.
  String? get effectiveUid =>
      _account?.uid ?? (debugForceGuest ? null : debugForceUid);
  String? get effectiveDisplayName =>
      _account?.displayName ?? debugForceDisplayName;
  String? get effectiveEmail => _account?.email ?? debugForceEmail;
  List<PlatformRole> get roles => debugForceRoles ?? _roles;
  bool get isLoading => _isLoading;
  String? get lastError => _lastError;

  /// 2026-11-06 : true dès que Firebase Auth a émis son premier état
  /// (connecté ou non) après le chargement de la page. Avant ça, `isSignedIn`
  /// vaut false même pour un chauffeur connecté : un écran ouvert à froid
  /// (retour de Stripe, lien reçu par courriel) ne doit pas rediriger vers
  /// la connexion tant que ce n'est pas résolu. Sans backend ou en test
  /// forcé, considéré résolu d'emblée.
  bool get authResolved =>
      _authResolved || !_backendConfigured || debugForceSignedIn;
  bool _authResolved = false;

  /// true une fois que les custom claims ont été chargés au moins une fois
  /// pour l'utilisateur courant (évite un flash "accès refusé" pendant le
  /// court instant où les claims sont encore en cours de lecture après
  /// authStateChanges()).
  bool get claimsLoaded => debugForceClaimsLoaded ?? _claimsLoaded;

  /// true si la dernière tentative de lecture des custom claims a échoué
  /// (erreur réseau/interop transitoire), PAS si l'utilisateur n'a
  /// simplement aucun rôle. Permet à l'UI/AdminLoginScreen de proposer un
  /// nouvel essai plutôt que de déconnecter à tort un compte légitime.
  bool get claimsFetchFailed =>
      debugForceClaimsFetchFailed ?? _claimsFetchFailed;

  bool hasRole(PlatformRole role) => roles.contains(role);
  bool get isAdminOrAbove =>
      hasRole(PlatformRole.admin) || hasRole(PlatformRole.superAdmin);
  bool get isSuperAdmin => hasRole(PlatformRole.superAdmin);

  /// Phase 2 — portail analyste : un analyste doit pouvoir accéder à
  /// `/admin/chauffeurs` (consulter/approuver/refuser des dossiers) sans
  /// pour autant avoir les droits admin/super_admin complets. Reflète
  /// exactement `PlatformRoleX.canReviewDrivers` côté serveur
  /// (functions/src/lib/auth.ts: requireAnalystOrAbove).
  bool get isAnalystOrAbove => hasRole(PlatformRole.analyst) || isAdminOrAbove;

  Future<void> _onAuthChanged(fb.User? user) async {
    _authResolved = true;
    _user = user;
    _claimsLoaded = false;
    if (user == null || user.isAnonymous) {
      // Visiteur ou session invitée : aucun rôle, aucune source à classer
      // (la source est classée quand l'invité laisse son courriel).
      _roles = [];
      _claimsFetchFailed = false;
      _claimsLoaded = true;
    } else {
      await _refreshClaims(force: true);
      // Where this account came from (first visit), filed once.
      unawaited(AcquisitionTracker.reportFor(user.uid));
      // 2026-11-21 : compte de connexion sans fiche (écriture ratée à
      // l'inscription) → on la recrée à la connexion suivante.
      unawaited(_ensureProfileDocument(user));
    }
    notifyListeners();
  }

  /// Fiche `users/{uid}` manquante → recréée (client ; la règle `create`
  /// n'autorise que `roles: ['customer']`, le serveur ajuste ensuite).
  /// Silencieux : une connexion ne doit jamais échouer pour ça.
  Future<void> _ensureProfileDocument(fb.User user) async {
    try {
      final ref = FirebaseFirestore.instance.collection('users').doc(user.uid);
      if ((await ref.get()).exists) return;
      await ref.set(_initialProfile(
        uid: user.uid,
        email: user.email ?? '',
        fullName: user.displayName ?? '',
        emailVerified: user.emailVerified,
      ));
    } catch (_) {}
  }

  static Map<String, dynamic> _initialProfile({
    required String uid,
    required String email,
    required String fullName,
    bool emailVerified = false,
  }) => {
    'uid': uid,
    'email': email.trim(),
    'full_name': fullName.trim(),
    'roles': ['customer'],
    'created_at': DateTime.now().toIso8601String(),
    'is_disabled': false,
    'email_verified': emailVerified,
  };

  /// Lit les custom claims via getIdTokenResult(), avec retries courts pour
  /// absorber les erreurs transitoires (réseau, interop JS juste après un
  /// signIn/signOut sur Flutter Web). Ne met JAMAIS `_roles = []` sur simple
  /// échec réseau : dans ce cas `_claimsFetchFailed` est levé pour que
  /// l'appelant sache qu'il doit réessayer plutôt que conclure "pas de rôle".
  Future<void> _refreshClaims({bool force = false}) async {
    if (_user == null) return;
    const maxAttempts = 3;
    for (var attempt = 1; attempt <= maxAttempts; attempt++) {
      try {
        final tokenResult = await _user!.getIdTokenResult(force);
        final claims = tokenResult.claims;
        final rawRoles = (claims?['roles'] as List?)
            ?.map((e) => e.toString())
            .toList();
        if (rawRoles != null && rawRoles.isNotEmpty) {
          _roles = rawRoles
              .map(PlatformRoleX.tryFromClaim)
              .whereType<PlatformRole>()
              .toList();
        } else if (claims?['role'] != null) {
          final parsedRole = PlatformRoleX.tryFromClaim(
            claims!['role'] as String,
          );
          _roles = parsedRole == null ? [] : [parsedRole];
        } else {
          _roles = [];
        }
        _claimsFetchFailed = false;
        _claimsLoaded = true;
        return;
      } catch (_) {
        if (attempt == maxAttempts) {
          // Échec persistant après plusieurs tentatives : on ne vide PAS
          // les rôles déjà connus (le cas échéant), on signale juste
          // l'échec pour que l'UI puisse réagir sans déconnecter le compte.
          _claimsFetchFailed = true;
          _claimsLoaded = true;
          return;
        }
        await Future.delayed(Duration(milliseconds: 300 * attempt));
      }
    }
  }

  /// À appeler après un `setUserRole` réussi côté serveur, pour que le
  /// client voie immédiatement le nouveau rôle sans se déconnecter.
  /// Refresh verification after the user follows the email link. Keep the
  /// auth-state subscription unchanged to avoid a token-refresh event loop.
  Future<void> reloadCurrentUser() async {
    if (!_backendConfigured) return;
    await _user?.reload();
    _user = fb.FirebaseAuth.instance.currentUser;
    await _refreshClaims(force: true);
    notifyListeners();
  }

  bool _guestSessionRefused = false;
  Future<bool>? _guestSessionPending;

  /// Ouvre une session invitée si personne n'est connecté. Retourne `false`
  /// quand ce n'est pas possible (pas de backend, connexion anonyme non
  /// activée dans Firebase, réseau) : la demande de livraison garde alors
  /// son bouton « Se connecter ».
  Future<bool> ensureGuestSession() {
    if (_user != null) return Future.value(true);
    // Jamais avant le premier état de connexion : une session invitée
    // ouverte trop tôt remplacerait le compte d'un client déjà connecté.
    if (!_backendConfigured || !_authResolved || _guestSessionRefused) {
      return Future.value(false);
    }
    return _guestSessionPending ??= _openGuestSession().whenComplete(
      () => _guestSessionPending = null,
    );
  }

  Future<bool> _openGuestSession() async {
    try {
      final current = fb.FirebaseAuth.instance.currentUser;
      if (current != null) return true;
      await fb.FirebaseAuth.instance.signInAnonymously();
      return true;
    } on fb.FirebaseAuthException catch (e) {
      // Fournisseur désactivé : inutile de réessayer à chaque écran.
      if (e.code == 'operation-not-allowed' ||
          e.code == 'admin-restricted-operation') {
        _guestSessionRefused = true;
      }
      return false;
    } catch (_) {
      return false;
    }
  }

  /// Transforme la session invitée en vrai compte (même identifiant, donc
  /// le prix, les photos et le brouillon suivent) : courriel + mot de passe,
  /// courriel de vérification, puis fiche client complétée par le serveur.
  /// Retourne `null` si tout va bien, sinon un code : `email-in-use`,
  /// `weak-password`, `invalid-email`, `network`, `other`.
  Future<String?> upgradeGuestAccount({
    required String email,
    required String password,
    required String fullName,
    String locale = 'fr',
  }) async {
    final guest = _user;
    if (!_backendConfigured || guest == null || !guest.isAnonymous) {
      return 'other';
    }
    try {
      final linked = await guest.linkWithCredential(
        fb.EmailAuthProvider.credential(email: email.trim(), password: password),
      );
      final account = linked.user ?? guest;
      if (fullName.trim().isNotEmpty) {
        try {
          await account.updateDisplayName(fullName.trim());
        } catch (_) {}
      }
      try {
        await fb.FirebaseAuth.instance.setLanguageCode(locale);
        await account.sendEmailVerification();
      } catch (_) {
        // « Renvoyer le courriel » reste offert à l'étape suivante.
      }
      // Le jeton doit porter le courriel avant l'appel au serveur.
      await account.getIdToken(true);
      // Trois essais : un seul appel perdu laissait la fiche « invité »
      // alors que le compte existe (revue du 2026-11-27). Si les trois
      // échouent, rien ne bloque la réservation : la demande de livraison
      // refait l'appel à sa prochaine ouverture, et le serveur complète la
      // fiche lui-même à l'étape de la carte.
      for (var attempt = 1; attempt <= 3; attempt++) {
        try {
          await FirebaseFunctions.instance
              .httpsCallable('completeGuestAccount')
              .call({'fullName': fullName.trim()});
          break;
        } catch (_) {
          if (attempt < 3) {
            await Future.delayed(Duration(milliseconds: 400 * attempt));
          }
        }
      }
      await account.reload();
      _user = fb.FirebaseAuth.instance.currentUser;
      _claimsLoaded = false;
      await _refreshClaims(force: true);
      FunnelAnalytics.event('sign_up');
      notifyListeners();
      return null;
    } on fb.FirebaseAuthException catch (e) {
      FunnelAnalytics.event('sign_up_error', {'reason': e.code});
      return switch (e.code) {
        'email-already-in-use' ||
        'credential-already-in-use' ||
        'provider-already-linked' => 'email-in-use',
        'weak-password' => 'weak-password',
        'invalid-email' => 'invalid-email',
        'network-request-failed' => 'network',
        _ => 'other',
      };
    } catch (_) {
      FunnelAnalytics.event('sign_up_error', {'reason': 'unexpected'});
      return 'other';
    }
  }

  Future<void> refreshClaims() async {
    await _refreshClaims(force: true);
    notifyListeners();
  }

  Future<bool> signInWithEmailPassword({
    required String email,
    required String password,
  }) async {
    if (!_backendConfigured) {
      _lastError = 'Backend Firebase non configuré sur cet environnement.';
      notifyListeners();
      return false;
    }

    _isLoading = true;
    _lastError = null;
    notifyListeners();

    try {
      final cred = await fb.FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      _user = cred.user;
      _claimsLoaded = false;
      await _refreshClaims(force: true);
      _isLoading = false;
      notifyListeners();
      return true;
    } on fb.FirebaseAuthException catch (e) {
      _lastError = _mapErrorMessage(e.code);
      _isLoading = false;
      notifyListeners();
      return false;
    } catch (_) {
      _lastError = 'Une erreur inattendue est survenue. Réessayez.';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Crée un nouveau compte Firebase Auth (email/password) et un document
  /// `users/{uid}` initial avec `roles: ['customer']` (seule valeur permise
  /// par la règle `create` de `users/{userId}` — voir firestore.rules).
  /// Toute élévation de rôle ultérieure (ex: `driver`) passe par une Cloud
  /// Function dédiée (`registerAsDriver`), jamais par une écriture directe.
  Future<bool> signUpWithEmailPassword({
    required String email,
    required String password,
    required String fullName,
  }) async {
    if (!_backendConfigured) {
      _lastError = 'Backend Firebase non configuré sur cet environnement.';
      notifyListeners();
      return false;
    }

    _isLoading = true;
    _lastError = null;
    notifyListeners();

    try {
      final cred = await fb.FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: email.trim(),
            password: password,
          );
      await cred.user?.updateDisplayName(fullName.trim());
      // 2026-10-23: the verification email leaves at sign-up, so the
      // customer is not stopped at step 3 of a booking. Never blocks sign-up:
      // the booking flow offers "Renvoyer le courriel" if this fails.
      try {
        await fb.FirebaseAuth.instance.setLanguageCode('fr');
        await cred.user?.sendEmailVerification();
      } catch (_) {}

      // La fiche est ce qui rend le compte visible (admin, relances) : on
      // réessaie une fois, et si ça échoue quand même, le compte reste
      // utilisable — la fiche sera recréée à la prochaine connexion
      // (_ensureProfileDocument) ou par le rattrapage horaire du serveur.
      final profile = _initialProfile(
        uid: cred.user!.uid,
        email: email,
        fullName: fullName,
      );
      final ref = FirebaseFirestore.instance.collection('users').doc(cred.user!.uid);
      try {
        await ref.set(profile);
      } catch (_) {
        await Future<void>.delayed(const Duration(seconds: 2));
        try {
          await ref.set(profile);
        } catch (_) {}
      }

      _user = cred.user;
      _claimsLoaded = false;
      await _refreshClaims(force: true);
      _isLoading = false;
      FunnelAnalytics.event('sign_up');
      notifyListeners();
      return true;
    } on fb.FirebaseAuthException catch (e) {
      _lastError = _mapErrorMessage(e.code);
      _isLoading = false;
      // Inscription refusée (courriel déjà utilisé, mot de passe trop
      // court…) : comptée, pour voir combien de personnes butent ici.
      FunnelAnalytics.event('sign_up_error', {'reason': e.code});
      notifyListeners();
      return false;
    } catch (_) {
      FunnelAnalytics.event('sign_up_error', {'reason': 'unexpected'});
      _lastError = 'Une erreur inattendue est survenue. Réessayez.';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// CLI-01 / DRV-08 (2026-10-28) : courriel de réinitialisation du mot de
  /// passe, dans la langue de l'interface. Firebase ne révèle pas si le
  /// courriel existe (`user-not-found` est traité comme un succès) : on ne
  /// confirme jamais l'existence d'un compte à un tiers.
  Future<bool> sendPasswordReset({
    required String email,
    String locale = 'fr',
  }) async {
    if (!_backendConfigured) {
      _lastError = 'Backend Firebase non configuré sur cet environnement.';
      notifyListeners();
      return false;
    }
    final address = email.trim();
    if (address.isEmpty || !address.contains('@')) {
      _lastError = _mapErrorMessage('invalid-email');
      notifyListeners();
      return false;
    }
    try {
      await fb.FirebaseAuth.instance.setLanguageCode(locale);
      await fb.FirebaseAuth.instance.sendPasswordResetEmail(email: address);
      _lastError = null;
      notifyListeners();
      return true;
    } on fb.FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        _lastError = null;
        notifyListeners();
        return true;
      }
      _lastError = _mapErrorMessage(e.code);
      notifyListeners();
      return false;
    } catch (_) {
      _lastError = 'Une erreur inattendue est survenue. Réessayez.';
      notifyListeners();
      return false;
    }
  }

  String _mapErrorMessage(String code) {
    switch (code) {
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'Adresse courriel ou mot de passe incorrect.';
      case 'user-disabled':
        return 'Ce compte a été désactivé.';
      case 'too-many-requests':
        return 'Trop de tentatives. Réessayez plus tard.';
      case 'network-request-failed':
        return 'Erreur réseau. Vérifiez votre connexion.';
      case 'invalid-email':
        return 'Adresse courriel invalide.';
      default:
        return 'Connexion impossible ($code).';
    }
  }

  Future<void> signOut() async {
    if (!_backendConfigured) return;
    await fb.FirebaseAuth.instance.signOut();
    _user = null;
    _roles = [];
    _lastError = null;
    _claimsFetchFailed = false;
    // authStateChanges() va aussi émettre `null` et repasser par
    // _onAuthChanged, mais on met à jour l'état tout de suite ici pour un
    // retour visuel instantané ; _claimsLoaded reste `true` (aucun claim à
    // charger pour un utilisateur déconnecté).
    _claimsLoaded = true;
    notifyListeners();
  }

  @override
  void dispose() {
    _authSub?.cancel();
    super.dispose();
  }
}
