import 'package:chamalo_app/app/router/app_routes.dart';
import 'package:chamalo_app/features/auth/application/session_controller.dart';
import 'package:chamalo_app/features/auth/domain/login_identity.dart';
import 'package:chamalo_app/features/auth/presentation/forgot_password_page.dart';
import 'package:chamalo_app/features/auth/presentation/login_context_page.dart';
import 'package:chamalo_app/features/auth/presentation/login_page.dart';
import 'package:chamalo_app/features/home/presentation/home_page.dart';
import 'package:chamalo_app/features/membership/presentation/membership_page.dart';
import 'package:chamalo_app/features/notifications/presentation/notifications_page.dart';
import 'package:chamalo_app/features/profile/presentation/profile_page.dart';
import 'package:chamalo_app/features/progress/presentation/progress_page.dart';
import 'package:chamalo_app/features/routines/presentation/routine_detail_page.dart';
import 'package:chamalo_app/features/routines/presentation/routines_page.dart';
import 'package:chamalo_app/features/trainer/presentation/trainer_request_page.dart';
import 'package:chamalo_app/features/trainer/presentation/trainer_request_status_page.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: AppRoutes.login,
    redirect: (context, state) {
      final path = state.uri.path;
      final session = ref.read(sessionControllerProvider);

      if (session.identity == null) {
        return _publicRoutes.contains(path) ? null : AppRoutes.login;
      }
      if (session.location == null) {
        return path == AppRoutes.selectLocation
            ? null
            : AppRoutes.selectLocation;
      }
      if (session.role == null) {
        return path == AppRoutes.selectRole ? null : AppRoutes.selectRole;
      }
      if (session.role == LoginRole.trainer) {
        return path == AppRoutes.trainerHome ? null : AppRoutes.trainerHome;
      }
      if (_publicRoutes.contains(path) ||
          path == AppRoutes.selectLocation ||
          path == AppRoutes.selectRole ||
          path == AppRoutes.trainerHome) {
        return AppRoutes.home;
      }

      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        redirect: (context, state) => AppRoutes.login,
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
        path: AppRoutes.selectLocation,
        builder: (context, state) => const LoginContextPage(),
      ),
      GoRoute(
        path: AppRoutes.selectRole,
        builder: (context, state) => const LoginContextPage(selectRole: true),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: AppRoutes.trainerHome,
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
  ref.listen(sessionControllerProvider, (_, _) => router.refresh());
  ref.onDispose(router.dispose);
  return router;
});

const _publicRoutes = {
  AppRoutes.splash,
  AppRoutes.login,
  AppRoutes.forgotPassword,
};
