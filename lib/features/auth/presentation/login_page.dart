import 'package:chamalo_app/app/theme/app_gradients.dart';
import 'package:chamalo_app/app/theme/app_spacing.dart';
import 'package:chamalo_app/core/widgets/brand_mark.dart';
import 'package:chamalo_app/features/auth/presentation/widgets/login_panel.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(gradient: AppGradients.introBackground),
            ),
          ),
          const SafeArea(
            child: Padding(
              padding: EdgeInsets.all(AppSpacing.screenPadding),
              child: Align(
                alignment: Alignment.topLeft,
                child: BrandMark(size: 46),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.64,
              child: const LoginPanel(),
            ),
          ),
        ],
      ),
    );
  }
}
