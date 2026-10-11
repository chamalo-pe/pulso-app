import 'package:chamalo_app/app/theme/app_colors.dart';
import 'package:chamalo_app/app/theme/app_gradients.dart';
import 'package:chamalo_app/app/theme/app_motion.dart';
import 'package:chamalo_app/app/theme/app_radius.dart';
import 'package:flutter/material.dart';

class PrimaryCtaButton extends StatefulWidget {
  const PrimaryCtaButton({
    required this.label,
    required this.onPressed,
    super.key,
    this.icon,
    this.expand = true,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;
  final bool expand;

  @override
  State<PrimaryCtaButton> createState() => _PrimaryCtaButtonState();
}

class _PrimaryCtaButtonState extends State<PrimaryCtaButton> {
  bool _isPressed = false;

  void _setPressed(bool value) {
    setState(() {
      _isPressed = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    final content = Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: widget.expand ? MainAxisSize.max : MainAxisSize.min,
      children: [
        Text(
          widget.label,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: AppColors.pureWhite,
            fontWeight: FontWeight.w800,
          ),
        ),
        if (widget.icon != null) ...[
          const SizedBox(width: 10),
          Icon(widget.icon, color: AppColors.pureWhite, size: 20),
        ],
      ],
    );

    return AnimatedScale(
      scale: _isPressed ? 0.98 : 1,
      duration: AppMotion.fast,
      curve: AppMotion.standardCurve,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: widget.onPressed,
          onHighlightChanged: _setPressed,
          borderRadius: BorderRadius.circular(AppRadius.pill),
          child: Ink(
            width: widget.expand ? double.infinity : null,
            height: 56,
            padding: const EdgeInsets.symmetric(horizontal: 22),
            decoration: BoxDecoration(
              gradient: AppGradients.primaryCta,
              borderRadius: BorderRadius.circular(AppRadius.pill),
              boxShadow: [
                BoxShadow(
                  color: AppColors.orangeGlow.withAlpha(58),
                  blurRadius: 28,
                  offset: const Offset(0, 16),
                ),
              ],
            ),
            child: Center(child: content),
          ),
        ),
      ),
    );
  }
}
