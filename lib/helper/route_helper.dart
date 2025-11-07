import 'package:erecycle/view/screens/dashboard/dashboard_screen.dart';
import 'package:get/get.dart';

import '../view/screens/auth/login_screen.dart';
import '../view/screens/auth/register_screen.dart';
import '../view/screens/onboard/onboarding_screen.dart';
import '../view/screens/reward/reward_list_screen.dart';
import '../view/screens/splash/splash_screen.dart';

class RouteHelper {
  static const String initial = '/';
  static const String splash = '/splash';
  static const String onBoarding = '/on-boarding';
  static const String signIn = '/sign-in';
  static const String signUp = '/sign-up';
  static const String rewardList = '/reward-list';

  static String getInitialRoute() => '$initial';
  static String getSplashRoute() => '$splash';
  static String getOnBoardingRoute() => '$onBoarding';
  static String getSignInRoute(String page) => '$signIn?page=$page';
  static String getSignUpRoute() => '$signUp';
  static String getRewardListRoute() => '$rewardList';

  static List<GetPage> routes = [
    GetPage(name: splash, page: () => SplashScreen()),
    GetPage(name: onBoarding, page: () => OnBoardingScreen()),
    GetPage(name: signIn, page: () => SignInScreen()),
    GetPage(name: signUp, page: () => RegisterScreen()),
    GetPage(name: rewardList, page: () => RewardListScreen()),
    GetPage(name: initial, page: () => DashboardScreen(pageIndex: 0)),
  ];
}
