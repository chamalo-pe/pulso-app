import 'package:chamalo_app/app/router/app_routes.dart';
import 'package:chamalo_app/core/widgets/feature_placeholder_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RoutinesPage extends StatelessWidget {
  const RoutinesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return FeaturePlaceholderPage(
      title: 'Rutinas',
      subtitle: 'Listado inicial para rutinas asignadas y rutina del día.',
      icon: Icons.fitness_center_rounded,
      eyebrow: 'Entrenamiento',
      actions: [
        FeatureActionButton(
          label: 'Abrir rutina de hoy',
          icon: Icons.arrow_forward_rounded,
          primary: true,
          onPressed: () => context.go(AppRoutes.routineDetailPath('today')),
        ),
        FeatureActionButton(
          label: 'Volver al inicio',
          icon: Icons.home_rounded,
          onPressed: () => context.go(AppRoutes.home),
        ),
      ],
    );
  }
}
