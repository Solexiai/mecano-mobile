// ---------------------------------------------------------------------------
// NotificationsScreen — liste des notifications de l'utilisateur courant
// (Phase 5, partie 3, point 12).
//
// Simple mais réellement fonctionnel : compteur non lu, liste triée
// (récent -> ancien), état lu/non-lu visuellement distinct, date/heure,
// message traduit (résolu via titleKey/bodyKey + LocaleProvider.t()),
// tap -> markAsRead + navigation vers la destination liée. Pour une offre
// chauffeur `delivery_offer`, on ouvre la liste des demandes disponibles
// (l'offre n'est PAS encore une mission assignée). Pour les notifications de
// mission déjà attribuée, la navigation reste client -> suivi mission,
// chauffeur -> mission active.
// ---------------------------------------------------------------------------

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../backend/backend_locator.dart';
import '../../backend/repositories/firestore_query_window.dart';
import '../../backend/models/app_notification.dart';
import '../../core/app_colors.dart';
import '../../models/enums.dart';
import '../../providers/firebase_auth_provider.dart';
import '../../providers/locale_provider.dart';

class NotificationsScreen extends StatefulWidget {
  final String userId;
  const NotificationsScreen({super.key, required this.userId});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  int _window = kFirestoreLiveWindowStep;
  late Stream<List<AppNotification>> _stream;

  @override
  void initState() {
    super.initState();
    _refreshStream();
  }

  @override
  void didUpdateWidget(covariant NotificationsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.userId != widget.userId) {
      _window = kFirestoreLiveWindowStep;
      _refreshStream();
    }
  }

  void _refreshStream() {
    _stream = BackendLocator.notificationRepository.watchNotifications(
      widget.userId,
      limit: _window,
    );
  }

  void _loadMore() => setState(() {
    _window += kFirestoreLiveWindowStep;
    _refreshStream();
  });

  @override
  Widget build(BuildContext context) {
    final t = context.watch<LocaleProvider>().t;
    final locale = context.watch<LocaleProvider>().locale;
    final auth = context.watch<FirebaseAuthProvider>();
    final isDriver = auth.hasRole(PlatformRole.driver);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: IconButton(
          key: const Key('notifications-back-button'),
          tooltip: t('common_back'),
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (context.canPop()) {
              context.pop();
              return;
            }
            context.go(
              isDriver
                  ? '/$locale/fournisseur/tableau-de-bord'
                  : '/$locale/tableau-de-bord',
            );
          },
        ),
        title: Text(
          t('notifications_title'),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          TextButton(
            onPressed: () => BackendLocator.notificationRepository
                .markAllAsRead(widget.userId),
            child: Text(
              t('notifications_mark_all_read'),
              style: const TextStyle(fontSize: 12.5),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: StreamBuilder<List<AppNotification>>(
          stream: _stream,
          builder: (context, snap) {
            if (snap.connectionState == ConnectionState.waiting &&
                !snap.hasData) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const CircularProgressIndicator(),
                    const SizedBox(height: 12),
                    Text(t('notifications_loading')),
                  ],
                ),
              );
            }
            if (snap.hasError) {
              return Center(child: Text(t('notifications_error')));
            }
            final items = snap.data ?? const [];
            if (items.isEmpty) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.notifications_none,
                        size: 44,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        t('notifications_empty'),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              );
            }

            return Column(
              children: [
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(12),
                    itemCount: items.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (context, i) {
                      final n = items[i];
                      return _NotificationTile(
                        notification: n,
                        t: t,
                        onTap: () {
                          if (!n.isRead) {
                            // Phase 7, Bloc G (gap G-4) : `markAsRead()` est une
                            // écriture Firestore directe (pas de Cloud Function)
                            // qui peut échouer (réseau, permission transitoire).
                            // Le marquage lu/non-lu est un confort UX secondaire :
                            // son échec ne doit JAMAIS bloquer la navigation.
                            BackendLocator.notificationRepository
                                .markAsRead(widget.userId, n.id)
                                .catchError((_) {});
                          }

                          // Phase 8D : une notification `delivery_offer` pointe vers
                          // la liste des jobs. À ce stade aucun chauffeur n'a encore
                          // gagné l'acceptation atomique, donc l'écran Mission Active
                          // serait sémantiquement faux et potentiellement vide.
                          if (isDriver && n.type == 'delivery_offer') {
                            context.go('/$locale/fournisseur/tableau-de-bord');
                            return;
                          }
                          // Dossier en suspens pour documents (2026-11-19) :
                          // la page du dossier montre quoi fournir.
                          if (n.type == 'driver_documents_required') {
                            context.go('/$locale/devenir-chauffeur/statut');
                            return;
                          }
                          // Remis hors service par le serveur (2026-11-28) :
                          // le tableau de bord porte le bouton GO.
                          if (isDriver && n.type == 'driver_service_ended') {
                            context.go('/$locale/fournisseur/tableau-de-bord');
                            return;
                          }

                          final missionId = n.missionId;
                          if (missionId == null || missionId.isEmpty) return;
                          if (isDriver) {
                            context.go(
                              '/$locale/fournisseur/mission/$missionId',
                            );
                          } else {
                            context.go('/$locale/livraison/suivi/$missionId');
                          }
                        },
                      );
                    },
                  ),
                ),
                if (items.length >= _window)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
                    child: OutlinedButton.icon(
                      key: const Key('notifications-load-more'),
                      onPressed: _loadMore,
                      icon: const Icon(Icons.expand_more),
                      label: Text(t('common_load_more')),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  final AppNotification notification;
  final String Function(String) t;
  final VoidCallback onTap;
  const _NotificationTile({
    required this.notification,
    required this.t,
    required this.onTap,
  });

  String _formatDateTime(DateTime dt) {
    final local = dt.toLocal();
    final now = DateTime.now();
    if (now.difference(local).inMinutes < 1) return t('notifications_just_now');
    final d = local.day.toString().padLeft(2, '0');
    final m = local.month.toString().padLeft(2, '0');
    final h = local.hour.toString().padLeft(2, '0');
    final min = local.minute.toString().padLeft(2, '0');
    // Bloc K2 (K2-3) : connecteur localisé au lieu de 'à' codé en dur.
    return '$d/$m ${t('datetime_connector_at')} $h:$min';
  }

  @override
  Widget build(BuildContext context) {
    final unread = !notification.isRead;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: unread
              ? AppColors.info.withValues(alpha: 0.08)
              : Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: unread
                ? AppColors.info.withValues(alpha: 0.35)
                : AppColors.border,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 8,
              height: 8,
              margin: const EdgeInsets.only(top: 5),
              decoration: BoxDecoration(
                color: unread ? AppColors.info : Colors.transparent,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    t(notification.titleKey),
                    style: TextStyle(
                      fontWeight: unread ? FontWeight.w800 : FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    t(notification.bodyKey),
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _formatDateTime(notification.createdAt),
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            if (notification.missionId != null)
              const Icon(
                Icons.chevron_right,
                color: AppColors.textSecondary,
                size: 20,
              ),
          ],
        ),
      ),
    );
  }
}
