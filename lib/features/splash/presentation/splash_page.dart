import 'package:chamalo_app/app/theme/app_colors.dart';
import 'package:chamalo_app/app/theme/app_gradients.dart';
import 'package:chamalo_app/app/theme/app_motion.dart';
import 'package:chamalo_app/app/theme/app_radius.dart';
import 'package:chamalo_app/app/theme/app_spacing.dart';
import 'package:chamalo_app/core/widgets/brand_mark.dart';
import 'package:chamalo_app/core/widgets/primary_cta_button.dart';
import 'package:chamalo_app/features/auth/presentation/widgets/login_panel.dart';
import 'package:flutter/material.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  bool _isLoginVisible = false;

  void _showLogin() {
    setState(() {
      _isLoginVisible = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final loginHeightFactor = constraints.maxHeight < 720 ? 0.66 : 0.56;
          final loginHeight = constraints.maxHeight * loginHeightFactor;

          return Stack(
            children: [
              const Positioned.fill(child: _IntroBackground()),
              Positioned.fill(
                child: _IntroContent(
                  isLoginVisible: _isLoginVisible,
                  onGetStarted: _showLogin,
                ),
              ),
              AnimatedPositioned(
                left: 0,
                right: 0,
                bottom: _isLoginVisible ? 0 : -loginHeight,
                height: loginHeight,
                duration: AppMotion.slow,
                curve: AppMotion.entranceCurve,
                child: const LoginPanel(),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _IntroBackground extends StatelessWidget {
  const _IntroBackground();

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(gradient: AppGradients.introBackground),
    );
  }
}

class _IntroContent extends StatelessWidget {
  const _IntroContent({
    required this.isLoginVisible,
    required this.onGetStarted,
  });

  final bool isLoginVisible;
  final VoidCallback onGetStarted;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        child: Column(
          children: [
            AnimatedAlign(
              alignment: isLoginVisible
                  ? Alignment.centerLeft
                  : Alignment.center,
              duration: AppMotion.standard,
              curve: AppMotion.standardCurve,
              child: BrandMark(size: isLoginVisible ? 46 : 52),
            ),
            const Spacer(),
            AnimatedSlide(
              offset: isLoginVisible ? const Offset(0, -0.3) : Offset.zero,
              duration: AppMotion.slow,
              curve: AppMotion.entranceCurve,
              child: AnimatedScale(
                scale: isLoginVisible ? 0.88 : 1,
                duration: AppMotion.slow,
                curve: AppMotion.entranceCurve,
                child: Column(
                  children: [
                    Text(
                      'Bienvenido,',
                      style: textTheme.bodyMedium?.copyWith(
                        color: AppColors.softPeach,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      'Entrena, mide y mejora cada día',
                      textAlign: TextAlign.center,
                      style: textTheme.displaySmall?.copyWith(
                        color: AppColors.pureWhite,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    const _PageIndicator(),
                  ],
                ),
              ),
            ),
            const Spacer(),
            AnimatedOpacity(
              opacity: isLoginVisible ? 0 : 1,
              duration: AppMotion.fast,
              child: IgnorePointer(
                ignoring: isLoginVisible,
                child: PrimaryCtaButton(
                  label: 'Empezar',
                  icon: Icons.arrow_forward_rounded,
                  onPressed: onGetStarted,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PageIndicator extends StatelessWidget {
  const _PageIndicator();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _IndicatorBar(color: AppColors.pureWhite, width: 34),
        const SizedBox(width: AppSpacing.xs),
        _IndicatorBar(color: AppColors.pureWhite.withAlpha(42), width: 18),
        const SizedBox(width: AppSpacing.xs),
        _IndicatorBar(color: AppColors.pureWhite.withAlpha(28), width: 18),
      ],
    );
  }
}

class _IndicatorBar extends StatelessWidget {
  const _IndicatorBar({required this.color, required this.width});

  final Color color;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: 4,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
    );
  }
}
