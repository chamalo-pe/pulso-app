import 'package:chamalo_app/app/router/app_routes.dart';
import 'package:chamalo_app/app/theme/app_colors.dart';
import 'package:chamalo_app/app/theme/app_radius.dart';
import 'package:chamalo_app/app/theme/app_spacing.dart';
import 'package:chamalo_app/features/auth/application/session_controller.dart';
import 'package:chamalo_app/features/auth/domain/login_identity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionControllerProvider);
    final textTheme = Theme.of(context).textTheme;
    final isTrainer = session.role == LoginRole.trainer;

    return Scaffold(
      appBar: AppBar(
        title: Text(isTrainer ? 'Inicio del entrenador' : 'Inicio'),
        actions: [
          if (!isTrainer)
            IconButton(
              tooltip: 'Notificaciones',
              onPressed: () => context.go(AppRoutes.notifications),
              icon: const Icon(Icons.notifications_none_rounded),
            ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.screenPadding),
          children: [
            Text(
              'Hola, ${session.memberName ?? ''}',
              style: textTheme.headlineSmall,
            ),
            if (session.location case final location?)
              Text(location.displayName, style: textTheme.bodyMedium),
            const SizedBox(height: AppSpacing.sm),
            if (!isTrainer) ...[
              Text(
                'Tu espacio para entrenar, medir progreso y solicitar apoyo.',
                style: textTheme.bodyMedium,
              ),
              const SizedBox(height: AppSpacing.xl),
              _HomeHighlightCard(
                title: 'Entrenamiento de hoy',
                subtitle: 'Fuerza superior',
                actionLabel: 'Ver rutinas',
                icon: Icons.fitness_center_rounded,
                onPressed: () => context.go(AppRoutes.routines),
              ),
              const SizedBox(height: AppSpacing.lg),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: AppSpacing.md,
                crossAxisSpacing: AppSpacing.md,
                childAspectRatio: 1.08,
                children: [
                  _HomeShortcut(
                    label: 'Membresía',
                    icon: Icons.badge_outlined,
                    onPressed: () => context.go(AppRoutes.membership),
                  ),
                  _HomeShortcut(
                    label: 'Progreso',
                    icon: Icons.query_stats_rounded,
                    onPressed: () => context.go(AppRoutes.progress),
                  ),
                  _HomeShortcut(
                    label: 'Trainer',
                    icon: Icons.support_agent_rounded,
                    onPressed: () => context.go(AppRoutes.trainerRequest),
                  ),
                  _HomeShortcut(
                    label: 'Perfil',
                    icon: Icons.person_outline_rounded,
                    onPressed: () => context.go(AppRoutes.profile),
                  ),
                ],
              ),
            ],
            const SizedBox(height: AppSpacing.xl),
            OutlinedButton.icon(
              onPressed: () {
                ref.read(sessionControllerProvider.notifier).signOut();
                context.go(AppRoutes.login);
              },
              icon: const Icon(Icons.logout_rounded),
              label: const Text('Cerrar sesión'),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeHighlightCard extends StatelessWidget {
  const _HomeHighlightCard({
    required this.title,
    required this.subtitle,
    required this.actionLabel,
    required this.icon,
    required this.onPressed,
  });

  final String title;
  final String subtitle;
  final String actionLabel;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: AppColors.charcoal,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.orangeGlow.withAlpha(72)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.orangeGlow, size: 32),
          const SizedBox(height: AppSpacing.xl),
          Text(title, style: textTheme.labelMedium),
          const SizedBox(height: AppSpacing.xs),
          Text(subtitle, style: textTheme.headlineSmall),
          const SizedBox(height: AppSpacing.xl),
          FilledButton(onPressed: onPressed, child: Text(actionLabel)),
        ],
      ),
    );
  }
}

class _HomeShortcut extends StatelessWidget {
  const _HomeShortcut({
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.charcoal,
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: AppColors.softPeach),
              const Spacer(),
              Text(label, style: Theme.of(context).textTheme.titleMedium),
            ],
          ),
        ),
      ),
    );
  }
}
