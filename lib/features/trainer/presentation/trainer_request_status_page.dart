import 'package:chamalo_app/app/router/app_routes.dart';
import 'package:chamalo_app/core/widgets/feature_placeholder_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TrainerRequestStatusPage extends StatelessWidget {
  const TrainerRequestStatusPage({super.key});

  @override
  Widget build(BuildContext context) {
    return FeaturePlaceholderPage(
      title: 'Estado de solicitud',
      subtitle: 'Aquí vivirán los estados: confirmación, buscando trainer, asignado y finalizado.',
      icon: Icons.sync_rounded,
      eyebrow: 'Trainer',
      actions: [
        FeatureActionButton(
          label: 'Nueva solicitud',
          icon: Icons.add_rounded,
          primary: true,
          onPressed: () => context.go(AppRoutes.trainerRequest),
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
