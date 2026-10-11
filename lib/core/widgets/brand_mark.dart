import 'package:chamalo_app/app/theme/app_colors.dart';
import 'package:chamalo_app/app/theme/app_radius.dart';
import 'package:flutter/material.dart';

class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.size = 56, this.showLabel = true});

  final double size;
  final bool showLabel;

  @override
  Widget build(BuildContext context) {
    final mark = Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.pureWhite.withAlpha(24),
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.pureWhite.withAlpha(70)),
      ),
      child: Text(
        'CH',
        style: Theme.of(context).textTheme.titleMedium
            ?.copyWith(color: AppColors.pureWhite, fontWeight: FontWeight.w900),
      ),
    );

    if (!showLabel) {
      return mark;
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        mark,
        const SizedBox(width: 12),
        Text(
          'Chamalo',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: AppColors.pureWhite,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}
