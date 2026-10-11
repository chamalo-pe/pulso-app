import 'package:chamalo_app/app/router/app_routes.dart';
import 'package:chamalo_app/app/theme/app_colors.dart';
import 'package:chamalo_app/app/theme/app_radius.dart';
import 'package:chamalo_app/app/theme/app_spacing.dart';
import 'package:chamalo_app/core/widgets/primary_cta_button.dart';
import 'package:chamalo_app/features/auth/application/session_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class LoginPanel extends ConsumerWidget {
  const LoginPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.pureWhite,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.sheet),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenPadding,
            AppSpacing.xxl,
            AppSpacing.screenPadding,
            AppSpacing.lg,
          ),
          child: SingleChildScrollView(
            child: Theme(
              data: Theme.of(context).copyWith(
                colorScheme: Theme.of(context).colorScheme.copyWith(
                  surface: AppColors.pureWhite,
                  onSurface: AppColors.bodyText,
                  primary: AppColors.rubyPrimary,
                ),
                textTheme: Theme.of(context).textTheme.apply(
                  bodyColor: AppColors.bodyText,
                  displayColor: AppColors.bodyText,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 44,
                      height: 5,
                      decoration: BoxDecoration(
                        color: AppColors.fieldStroke,
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Text(
                    'Inicia sesión',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: AppColors.bodyText,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    'Accede a tu membresía, rutinas y progreso.',
                    style: Theme.of(context).textTheme.bodyMedium
                        ?.copyWith(color: AppColors.subtleText),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  const TextField(
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      labelText: 'Correo',
                      hintText: 'tu@email.com',
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  const TextField(
                    obscureText: true,
                    textInputAction: TextInputAction.done,
                    decoration: InputDecoration(
                      labelText: 'Contraseña',
                      hintText: 'Ingresa tu contraseña',
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  PrimaryCtaButton(
                    label: 'Entrar',
                    onPressed: () {
                      ref.read(sessionControllerProvider.notifier).signIn();
                      context.go(AppRoutes.home);
                    },
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Center(
                    child: TextButton(
                      onPressed: () => context.go(AppRoutes.forgotPassword),
                      child: const Text('Olvidé mi contraseña'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
