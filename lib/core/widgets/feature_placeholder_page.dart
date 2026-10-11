import 'package:chamalo_app/app/theme/app_colors.dart';
import 'package:chamalo_app/app/theme/app_radius.dart';
import 'package:chamalo_app/app/theme/app_spacing.dart';
import 'package:flutter/material.dart';

class FeaturePlaceholderPage extends StatelessWidget {
  const FeaturePlaceholderPage({
    required this.title,
    required this.subtitle,
    required this.icon,
    super.key,
    this.eyebrow = 'Próximamente',
    this.actions = const [],
    this.body,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final String eyebrow;
  final List<Widget> actions;
  final Widget? body;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.screenPadding),
          children: [
            Container(
              padding: const EdgeInsets.all(AppSpacing.xl),
              decoration: BoxDecoration(
                color: AppColors.charcoal,
                borderRadius: BorderRadius.circular(AppRadius.lg),
                border: Border.all(color: AppColors.rubyPrimary.withAlpha(70)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: AppColors.rubyPrimary.withAlpha(46),
                      borderRadius: BorderRadius.circular(AppRadius.md),
                    ),
                    child: Icon(icon, color: AppColors.softPeach),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Text(
                    eyebrow.toUpperCase(),
                    style: textTheme.labelMedium?.copyWith(
                      color: AppColors.orangeGlow,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(title, style: textTheme.headlineSmall),
                  const SizedBox(height: AppSpacing.sm),
                  Text(subtitle, style: textTheme.bodyMedium),
                ],
              ),
            ),
            if (body != null) ...[const SizedBox(height: AppSpacing.xl), body!],
            if (actions.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.xl),
              ...actions.map(
                (action) => Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: action,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class FeatureActionButton extends StatelessWidget {
  const FeatureActionButton({
    required this.label,
    required this.icon,
    required this.onPressed,
    super.key,
    this.primary = false,
  });

  final String label;
  final IconData icon;
  final VoidCallback onPressed;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    if (primary) {
      return FilledButton.icon(
        onPressed: onPressed,
        icon: Icon(icon),
        label: Text(label),
      );
    }

    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.offWhite,
        minimumSize: const Size.fromHeight(52),
        side: BorderSide(color: AppColors.offWhite.withAlpha(56)),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
      ),
    );
  }
}
