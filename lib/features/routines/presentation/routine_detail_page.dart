import 'package:chamalo_app/app/router/app_routes.dart';
import 'package:chamalo_app/core/widgets/feature_placeholder_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RoutineDetailPage extends StatelessWidget {
  const RoutineDetailPage({required this.routineId, super.key});

  final String routineId;

  @override
  Widget build(BuildContext context) {
    return FeaturePlaceholderPage(
      title: 'Detalle de rutina',
      subtitle:
          'Rutina `$routineId`: aquí irán ejercicios, series, repeticiones e instrucciones.',
      icon: Icons.format_list_bulleted_rounded,
      eyebrow: 'Rutina',
      actions: [
        FeatureActionButton(
          label: 'Volver a rutinas',
          icon: Icons.arrow_back_rounded,
          onPressed: () => context.go(AppRoutes.routines),
        ),
      ],
    );
  }
}
