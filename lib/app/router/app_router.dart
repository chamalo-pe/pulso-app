import 'package:chamalo_app/app/router/app_routes.dart';
import 'package:chamalo_app/features/auth/application/session_controller.dart';
import 'package:chamalo_app/features/auth/presentation/forgot_password_page.dart';
import 'package:chamalo_app/features/auth/presentation/login_page.dart';
import 'package:chamalo_app/features/home/presentation/home_page.dart';
import 'package:chamalo_app/features/membership/presentation/membership_page.dart';
import 'package:chamalo_app/features/notifications/presentation/notifications_page.dart';
import 'package:chamalo_app/features/profile/presentation/profile_page.dart';
import 'package:chamalo_app/features/progress/presentation/progress_page.dart';
import 'package:chamalo_app/features/routines/presentation/routine_detail_page.dart';
import 'package:chamalo_app/features/routines/presentation/routines_page.dart';
import 'package:chamalo_app/features/splash/presentation/splash_page.dart';
import 'package:chamalo_app/features/trainer/presentation/trainer_request_page.dart';
import 'package:chamalo_app/features/trainer/presentation/trainer_request_status_page.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final session = ref.watch(sessionControllerProvider);

  return GoRouter(
    initialLocation: AppRoutes.splash,
    redirect: (context, state) {
      final path = state.uri.path;
      final isAuthRoute = _authRoutes.contains(path);

      if (!session.isAuthenticated && !isAuthRoute) {
        return AppRoutes.splash;
      }

      if (session.isAuthenticated && isAuthRoute) {
        return AppRoutes.home;
      }

      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        builder: (context, state) => const ForgotPasswordPage(),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: AppRoutes.membership,
        builder: (context, state) => const MembershipPage(),
      ),
      GoRoute(
        path: AppRoutes.routines,
        builder: (context, state) => const RoutinesPage(),
      ),
      GoRoute(
        path: AppRoutes.routineDetail,
        builder: (context, state) {
          return RoutineDetailPage(
            routineId: state.pathParameters['id'] ?? 'today',
          );
        },
      ),
      GoRoute(
        path: AppRoutes.progress,
        builder: (context, state) => const ProgressPage(),
      ),
      GoRoute(
        path: AppRoutes.profile,
        builder: (context, state) => const ProfilePage(),
      ),
      GoRoute(
        path: AppRoutes.notifications,
        builder: (context, state) => const NotificationsPage(),
      ),
      GoRoute(
        path: AppRoutes.trainerRequest,
        builder: (context, state) => const TrainerRequestPage(),
      ),
      GoRoute(
        path: AppRoutes.trainerRequestStatus,
        builder: (context, state) => const TrainerRequestStatusPage(),
      ),
    ],
  );
});

const _authRoutes = {
  AppRoutes.splash,
  AppRoutes.login,
  AppRoutes.forgotPassword,
};
