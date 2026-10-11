import 'package:chamalo_app/app/router/app_routes.dart';
import 'package:chamalo_app/core/widgets/feature_placeholder_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProgressPage extends StatelessWidget {
  const ProgressPage({super.key});

  @override
  Widget build(BuildContext context) {
    return FeaturePlaceholderPage(
      title: 'Progreso',
      subtitle: 'Base para métricas, rachas, estadísticas y gráficos.',
      icon: Icons.query_stats_rounded,
      eyebrow: 'Medición',
      actions: [
        FeatureActionButton(
          label: 'Volver al inicio',
          icon: Icons.home_rounded,
          onPressed: () => context.go(AppRoutes.home),
        ),
      ],
    );
  }
}
