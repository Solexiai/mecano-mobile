import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../services/driver_presence.dart';

/// Carte du tableau de bord : chauffeurs en service.
///
/// 2026-11-28 (Daniel : « aucun chauffeur ne peut se connecter ») : la carte
/// comptait seulement les chauffeurs dont l'application était ouverte à
/// l'écran (signal de moins de 90 s). Un chauffeur en service, téléphone dans
/// la poche, comptait pour zéro. Le grand chiffre est maintenant le nombre de
/// chauffeurs en service (ils ont appuyé sur GO et reçoivent les demandes) ;
/// l'application ouverte devient un détail de la deuxième ligne.
class AdminDriverPresenceCard extends StatelessWidget {
  const AdminDriverPresenceCard({super.key, required this.locale});
  final String locale;

  String _copy(String fr, String en, String es) => switch (locale) {
    'fr' => fr,
    'es' => es,
    _ => en,
  };

  @override
  Widget build(BuildContext context) => DriverServiceView(
    builder: (context, service) => DriverPresenceView(
      builder: (context, open) {
        final details = <String>[
          _copy(
            // 2026-11-28 : le serveur repasse hors service tout chauffeur
            // sans signal depuis 15 min (endInactiveDriverService).
            'Connectés en direct (signal de moins de 15 min) : ils reçoivent les demandes',
            'Live (signal within 15 min): they receive requests',
            'En directo (señal de menos de 15 min): reciben solicitudes',
          ),
          if (service != null && service.onMission.isNotEmpty)
            _copy(
              '${service.onMission.length} en mission',
              '${service.onMission.length} on a job',
              '${service.onMission.length} en misión',
            ),
          if (open != null)
            _copy(
              '${open.length} avec l’application ouverte',
              '${open.length} with the app open',
              '${open.length} con la aplicación abierta',
            ),
          _copy('Voir la liste', 'View list', 'Ver lista'),
        ];
        return Card(
          child: InkWell(
            key: const Key('admin-connected-drivers'),
            onTap: () =>
                context.go('/$locale/admin/chauffeurs?filter=in_service'),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  const Icon(Icons.wifi_tethering),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _copy(
                            'Chauffeurs en service',
                            'Drivers on duty',
                            'Conductores en servicio',
                          ),
                        ),
                        Text(
                          service?.inService.length.toString() ?? '—',
                          key: const Key('admin-drivers-in-service-count'),
                          semanticsLabel: service == null
                              ? _copy(
                                  'Nombre indisponible',
                                  'Count unavailable',
                                  'Número no disponible',
                                )
                              : null,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(details.join(' · ')),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right),
                ],
              ),
            ),
          ),
        );
      },
    ),
  );
}
