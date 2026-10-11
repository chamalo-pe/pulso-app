import 'package:chamalo_app/app/router/app_routes.dart';
import 'package:chamalo_app/core/widgets/feature_placeholder_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MembershipPage extends StatelessWidget {
  const MembershipPage({super.key});

  @override
  Widget build(BuildContext context) {
    return FeaturePlaceholderPage(
      title: 'Membresía',
      subtitle: 'Aquí se mostrará el plan activo, vigencia y QR de check-in.',
      icon: Icons.qr_code_2_rounded,
      eyebrow: 'Socio',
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
