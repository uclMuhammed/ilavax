import 'package:core/utils/constants.dart';

enum Routes {
  login,
  register,
  forgotPassword,
  home,
  emailVerification,
  profile,
  plansDetail,
  filteredPlans,
  testScreen,
}

extension AppRouteExtension on Routes {
  String get path {
    switch (this) {
      case Routes.login:
        return AppRouteConstants.routeLogin;
      case Routes.register:
        return AppRouteConstants.routeRegister;
      case Routes.forgotPassword:
        return AppRouteConstants.routeForgotPassword;
      case Routes.home:
        return AppRouteConstants.routeHome;
      case Routes.emailVerification:
        return AppRouteConstants.routeEmailVerification;
      case Routes.profile:
        return AppRouteConstants.routeProfile;
      case Routes.plansDetail:
        return AppRouteConstants.plansDetail;
      case Routes.filteredPlans:
        return AppRouteConstants.filteredPlans;
      case Routes.testScreen:
        return AppRouteConstants.testScreen;
    }
  }

  String get name {
    switch (this) {
      case Routes.login:
        return AppRouteConstants.routeLogin;
      case Routes.register:
        return AppRouteConstants.routeRegister;
      case Routes.forgotPassword:
        return AppRouteConstants.routeForgotPassword;
      case Routes.home:
        return AppRouteConstants.routeHome;
      case Routes.emailVerification:
        return AppRouteConstants.routeEmailVerification;
      case Routes.profile:
        return AppRouteConstants.routeProfile;
      case Routes.plansDetail:
        return AppRouteConstants.plansDetail;
      case Routes.filteredPlans:
        return AppRouteConstants.filteredPlans;
      case Routes.testScreen:
        return AppRouteConstants.testScreen;
    }
  }
}
