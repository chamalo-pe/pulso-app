import 'package:chamalo_app/app/router/app_routes.dart';
import 'package:chamalo_app/core/widgets/feature_placeholder_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return FeaturePlaceholderPage(
      title: 'Recuperar contraseña',
      subtitle: 'Acércate a la recepción de tu gimnasio con tu documento de identidad para restablecer tu contraseña.',
      icon: Icons.lock_reset_rounded,
      eyebrow: 'Acceso',
      actions: [
        FeatureActionButton(
          label: 'Volver al login',
          icon: Icons.arrow_back_rounded,
          onPressed: () => context.go(AppRoutes.login),
        ),
      ],
    );
  }
}
