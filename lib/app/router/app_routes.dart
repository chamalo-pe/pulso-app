abstract final class AppRoutes {
  static const splash = '/splash';
  static const login = '/login';
  static const forgotPassword = '/forgot-password';
  static const selectLocation = '/login/location';
  static const selectRole = '/login/role';
  static const home = '/home';
  static const trainerHome = '/trainer/home';
  static const membership = '/membership';
  static const routines = '/routines';
  static const routineDetail = '/routines/:id';
  static const progress = '/progress';
  static const profile = '/profile';
  static const notifications = '/notifications';
  static const trainerRequest = '/trainer/request';
  static const trainerRequestStatus = '/trainer/request/status';

  static String routineDetailPath(String id) => '/routines/$id';
}
