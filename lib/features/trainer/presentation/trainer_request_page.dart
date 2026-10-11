import 'package:chamalo_app/app/router/app_routes.dart';
import 'package:chamalo_app/core/widgets/feature_placeholder_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TrainerRequestPage extends StatelessWidget {
  const TrainerRequestPage({super.key});

  @override
  Widget build(BuildContext context) {
    return FeaturePlaceholderPage(
      title: 'Solicitar trainer',
      subtitle:
          'Formulario inicial para pedir asistencia durante el entrenamiento.',
      icon: Icons.support_agent_rounded,
      eyebrow: 'Asistencia',
      actions: [
        FeatureActionButton(
          label: 'Simular solicitud',
          icon: Icons.arrow_forward_rounded,
          primary: true,
          onPressed: () => context.go(AppRoutes.trainerRequestStatus),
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
