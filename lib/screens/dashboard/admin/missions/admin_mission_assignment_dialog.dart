import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../../../backend/models/delivery_mission.dart';
import '../../../../backend/models/driver_profile_v2.dart';
import '../../../../core/app_colors.dart';
import '../../../../models/enums.dart';

Future<void> showAdminMissionAssignmentDialog(
  BuildContext context, {
  required DeliveryMission mission,
  required bool isFrench,
}) => showDialog<void>(
  context: context,
  builder: (_) => _AssignmentDialog(mission: mission, isFrench: isFrench),
);

class _AssignmentDialog extends StatefulWidget {
  const _AssignmentDialog({required this.mission, required this.isFrench});
  final DeliveryMission mission;
  final bool isFrench;

  @override
  State<_AssignmentDialog> createState() => _AssignmentDialogState();
}

class _AssignmentDialogState extends State<_AssignmentDialog> {
  String? _assigningDriverId;
  bool _internalTest = false;
  bool _isSuperAdmin = false;
  bool _loadingAccess = true;

  /// Exception véhicule (Daniel, 2026-12-11) : montrer aussi les chauffeurs
  /// dont le véhicule inscrit ne correspond pas à la demande, parce que le
  /// chauffeur fera la livraison avec un autre véhicule (camionnette louée).
  /// Éteinte à chaque ouverture ; la raison est exigée et gardée au dossier
  /// par le serveur (adminAssignDelivery).
  bool _vehicleException = false;
  final _exceptionReason = TextEditingController();
  static const _reasonMinLength = 10;
  bool _reasonMissing = false;

  @override
  void initState() {
    super.initState();
    _loadAccess();
  }

  @override
  void dispose() {
    _exceptionReason.dispose();
    super.dispose();
  }

  Future<void> _loadAccess() async {
    try {
      final tokenResult =
          await FirebaseAuth.instance.currentUser?.getIdTokenResult(true);
      final claims = tokenResult?.claims;
      final rawRoles = claims?['roles'];
      final roles = rawRoles is Iterable
          ? rawRoles.map((role) => role.toString()).toSet()
          : <String>{};
      final superAdmin =
          roles.contains('super_admin') ||
          claims?['role']?.toString() == 'super_admin';
      if (!mounted) return;
      setState(() {
        _isSuperAdmin = superAdmin;
        // 2026-12-08 : mode RÉEL par défaut. Avant le lancement, la fenêtre
        // s'ouvrait en « test interne » pour un super-administrateur ; avec
        // de vraies clientes, un clic sur « Tester » aurait retiré le
        // paiement et le versement d'une vraie livraison. Le test reste
        // possible : il faut l'allumer soi-même à chaque fois.
        _internalTest = false;
        _loadingAccess = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _internalTest = false;
        _loadingAccess = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(widget.isFrench ? 'Assigner un chauffeur' : 'Assign a driver'),
    content: SizedBox(
      width: 560,
      child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: FirebaseFirestore.instance
            .collection('driver_profiles')
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Text(
              widget.isFrench
                  ? 'Impossible de charger les chauffeurs.'
                  : 'Unable to load drivers.',
            );
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final exception = _vehicleException && !_internalTest;
          final drivers =
              snapshot.data!.docs
                  .map((d) => DriverProfileV2.fromJson(d.id, d.data()))
                  .where(exception ? _isAssignable : _isEligible)
                  .toList()
                ..sort((a, b) => a.fullName.compareTo(b.fullName));
          return ListView(
            shrinkWrap: true,
            children: [
              if (_loadingAccess) ...[
                const LinearProgressIndicator(),
                const SizedBox(height: 14),
              ],
              if (_isSuperAdmin) ...[
                _modeSelector(),
                const SizedBox(height: 14),
              ],
              if (!_internalTest) ...[
                _exceptionSelector(),
                const SizedBox(height: 14),
              ],
              if (drivers.isEmpty)
                Text(
                  exception
                      ? (widget.isFrench
                            ? 'Aucun chauffeur approuvé et disponible.'
                            : 'No approved and available driver.')
                      : (widget.isFrench
                            ? 'Aucun chauffeur approuvé, disponible et compatible.'
                            : 'No approved, available and compatible driver.'),
                )
              else ...[
                Text(
                  exception
                      ? (widget.isFrench
                            ? 'Tous les chauffeurs approuvés et disponibles :'
                            : 'All approved and available drivers:')
                      : (widget.isFrench
                            ? 'Chauffeurs compatibles avec le véhicule demandé :'
                            : 'Drivers compatible with the requested vehicle:'),
                  style: const TextStyle(color: AppColors.textSecondary),
                ),
                const SizedBox(height: 10),
                ...drivers.map(_driverTile),
              ],
            ],
          );
        },
      ),
    ),
    actions: [
      TextButton(
        onPressed: _assigningDriverId == null
            ? () => Navigator.pop(context)
            : null,
        child: Text(widget.isFrench ? 'Annuler' : 'Cancel'),
      ),
    ],
  );

  Widget _modeSelector() => Container(
    decoration: BoxDecoration(
      color: AppColors.warning.withValues(alpha: 0.10),
      borderRadius: BorderRadius.circular(14),
      border: Border.all(
        color: AppColors.warning.withValues(alpha: 0.45),
      ),
    ),
    child: SwitchListTile.adaptive(
      value: _internalTest,
      onChanged: _assigningDriverId == null
          ? (value) => setState(() => _internalTest = value)
          : null,
      secondary: const Icon(
        Icons.science_outlined,
        color: AppColors.warningText,
      ),
      title: Text(
        widget.isFrench
            ? 'Mode test interne'
            : 'Internal test mode',
        style: const TextStyle(fontWeight: FontWeight.w800),
      ),
      subtitle: Text(
        widget.isFrench
            ? 'Aucun paiement, revenu ou versement réel.'
            : 'No real payment, revenue or driver payout.',
      ),
    ),
  );

  Widget _exceptionSelector() => Container(
    decoration: BoxDecoration(
      color: AppColors.warning.withValues(alpha: 0.10),
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: AppColors.warning.withValues(alpha: 0.45)),
    ),
    child: Column(
      children: [
        SwitchListTile.adaptive(
          key: const ValueKey('assign-vehicle-exception'),
          value: _vehicleException,
          onChanged: _assigningDriverId == null
              ? (value) => setState(() => _vehicleException = value)
              : null,
          secondary: const Icon(
            Icons.swap_horiz,
            color: AppColors.warningText,
          ),
          title: Text(
            widget.isFrench ? 'Exception véhicule' : 'Vehicle exception',
            style: const TextStyle(fontWeight: FontWeight.w800),
          ),
          subtitle: Text(
            widget.isFrench
                ? 'Le chauffeur fera la livraison avec un autre véhicule que celui inscrit (camionnette louée, par exemple).'
                : 'The driver will do the delivery with a vehicle other than the registered one (a rented pickup, for example).',
          ),
        ),
        if (_vehicleException)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: TextField(
              key: const ValueKey('assign-vehicle-exception-reason'),
              controller: _exceptionReason,
              maxLength: 300,
              maxLines: 2,
              minLines: 1,
              decoration: InputDecoration(
                labelText: widget.isFrench
                    ? 'Raison (gardée au dossier)'
                    : 'Reason (kept on file)',
                errorText: _reasonMissing
                    ? (widget.isFrench
                          ? 'Écrivez la raison (au moins $_reasonMinLength caractères).'
                          : 'Write the reason (at least $_reasonMinLength characters).')
                    : null,
                border: const OutlineInputBorder(),
              ),
            ),
          ),
      ],
    ),
  );

  /// Approuvé, documents valides et pas déjà en mission : ce que le serveur
  /// exige toujours, même avec l'exception véhicule.
  bool _isAssignable(DriverProfileV2 driver) =>
      driver.status == DriverStatus.approved &&
      driver.documentsAllValid &&
      driver.onlineStatus != DriverOnlineStatus.onMission;

  /// ADM-06 (2026-10-28) : mêmes critères que le serveur (adminAssignDelivery) :
  /// approuvé, documents valides, pas déjà en mission, et une catégorie de
  /// véhicule acceptée parmi celles de la demande. Pour une réservation
  /// « jugement du chauffeur », la demande porte plusieurs catégories
  /// (`booking_snapshot.eligible_categories`), pas une seule.
  bool _isEligible(DriverProfileV2 driver) =>
      _isAssignable(driver) && _servesMission(driver);

  static String _normalizeCategory(String raw) =>
      raw.toLowerCase().replaceAll('_', '').replaceAll('-', '').trim();

  /// 2026-11-26 : un VUS avec remorque reçoit les demandes d'un pick-up
  /// (même règle que `dispatchCategory` côté serveur).
  static String _dispatchCategory(String raw) {
    final normalized = _normalizeCategory(raw);
    return normalized == 'suvwithtrailer' ? 'pickuptruck' : normalized;
  }

  bool _servesMission(DriverProfileV2 driver) {
    final accepted = driver.acceptedVehicleCategories
        .map((c) => _dispatchCategory(c.firestoreValue))
        .toSet();
    final snapshot = widget.mission.bookingSnapshot;
    final eligible = snapshot?['eligible_categories'];
    final wanted = snapshot?['vehicle_assessment'] == 'driver_judgement' && eligible is List
        ? eligible.whereType<String>().map(_normalizeCategory).toList()
        : [_normalizeCategory(widget.mission.requiredVehicleCategory.firestoreValue)];
    return wanted.any(accepted.contains);
  }

  Widget _driverTile(DriverProfileV2 driver) {
    final busy = _assigningDriverId == driver.uid;
    final place = [
      driver.city,
      driver.baseRegion,
    ].where((v) => v.trim().isNotEmpty).toSet().join(' • ');
    final otherVehicle = !_internalTest && !_servesMission(driver);
    return Card(
      child: ListTile(
        leading: const CircleAvatar(child: Icon(Icons.local_shipping_outlined)),
        title: Text(driver.fullName.isEmpty ? driver.uid : driver.fullName),
        subtitle: Text(
          [
            place.isEmpty
                ? (widget.isFrench
                      ? 'Région non indiquée'
                      : 'Region not provided')
                : place,
            if (otherVehicle)
              widget.isFrench
                  ? 'Véhicule inscrit différent de la demande'
                  : 'Registered vehicle differs from the request',
          ].join('\n'),
        ),
        trailing: busy
            ? const SizedBox.square(
                dimension: 24,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : FilledButton(
                onPressed: _assigningDriverId == null && !_loadingAccess
                    ? () => _confirmAndAssign(driver)
                    : null,
                child: Text(
                  _internalTest
                      ? (widget.isFrench ? 'Tester' : 'Test')
                      : (widget.isFrench ? 'Assigner' : 'Assign'),
                ),
              ),
      ),
    );
  }

  Future<void> _confirmAndAssign(DriverProfileV2 driver) async {
    // L'exception ne part au serveur que pour un chauffeur qui en a besoin.
    final needsException =
        !_internalTest && _vehicleException && !_servesMission(driver);
    final reason = _exceptionReason.text.trim();
    if (needsException && reason.length < _reasonMinLength) {
      // Message sous le champ : un bandeau resterait caché derrière la fenêtre.
      setState(() => _reasonMissing = true);
      return;
    }
    if (_reasonMissing) setState(() => _reasonMissing = false);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(
          widget.isFrench ? 'Confirmer l’attribution' : 'Confirm assignment',
        ),
        content: Text(
          _internalTest
              ? (widget.isFrench
                    ? 'Assigner cette mission à ${driver.fullName} en mode test interne? '
                          'Aucun paiement, revenu ou versement réel ne sera créé.'
                    : 'Assign this job to ${driver.fullName} in internal test mode? '
                          'No real payment, revenue or payout will be created.')
              : [
                  widget.isFrench
                      ? 'Assigner cette mission à ${driver.fullName}? '
                            'Le paiement réel sera autorisé comme lors d’une acceptation normale.'
                      : 'Assign this job to ${driver.fullName}? '
                            'A real payment will be authorized as with a normal acceptance.',
                  if (needsException)
                    widget.isFrench
                        ? 'Exception véhicule : $reason'
                        : 'Vehicle exception: $reason',
                ].join('\n\n'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(widget.isFrench ? 'Annuler' : 'Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(widget.isFrench ? 'Confirmer' : 'Confirm'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() => _assigningDriverId = driver.uid);
    try {
      await FirebaseFunctions.instance
          .httpsCallable('adminAssignDelivery')
          .call({
            'missionId': widget.mission.id,
            'driverId': driver.uid,
            'assignmentMode': _internalTest ? 'internal_test' : 'standard',
            if (needsException) 'vehicleExceptionReason': reason,
          });
      if (!mounted) return;
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _internalTest
                ? (widget.isFrench
                      ? 'Test interne assigné à ${driver.fullName}. Aucun paiement réel.'
                      : 'Internal test assigned to ${driver.fullName}. No real payment.')
                : (widget.isFrench
                      ? 'Mission réelle assignée à ${driver.fullName}.'
                      : 'Real job assigned to ${driver.fullName}.'),
          ),
        ),
      );
    } on FirebaseFunctionsException catch (error) {
      if (!mounted) return;
      setState(() => _assigningDriverId = null);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            error.message ??
                (widget.isFrench
                    ? 'Attribution impossible.'
                    : 'Unable to assign the job.'),
          ),
          backgroundColor: AppColors.error,
        ),
      );
    } catch (_) {
      if (!mounted) return;
      setState(() => _assigningDriverId = null);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            widget.isFrench
                ? 'Attribution impossible.'
                : 'Unable to assign the job.',
          ),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }
}
