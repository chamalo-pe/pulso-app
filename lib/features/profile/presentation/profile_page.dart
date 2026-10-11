import 'package:chamalo_app/app/router/app_routes.dart';
import 'package:chamalo_app/core/widgets/feature_placeholder_page.dart';
import 'package:chamalo_app/features/auth/application/session_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return FeaturePlaceholderPage(
      title: 'Perfil',
      subtitle: 'Datos del socio, preferencias y cierre de sesión.',
      icon: Icons.person_outline_rounded,
      eyebrow: 'Cuenta',
      actions: [
        FeatureActionButton(
          label: 'Volver al inicio',
          icon: Icons.home_rounded,
          onPressed: () => context.go(AppRoutes.home),
        ),
        FeatureActionButton(
          label: 'Cerrar sesión mock',
          icon: Icons.logout_rounded,
          onPressed: () {
            ref.read(sessionControllerProvider.notifier).signOut();
            context.go(AppRoutes.splash);
          },
        ),
      ],
    );
  }
}
