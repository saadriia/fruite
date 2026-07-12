import 'package:flutter/material.dart';
import 'package:fruithub/features/Home/presentation/views/HomeView.dart';
import 'package:fruithub/features/auth/presentation/views/login_view.dart';
import 'package:fruithub/features/auth/presentation/views/signup_view.dart';
import 'package:fruithub/features/splash/presentaion/views/splash_view.dart';

import '../../features/on_Boarding/presentation/views/on_Boarding_view.dart';

//import '../../features/splash/presentaion/views/splash_view.dart';

Route<dynamic> onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case SplashView.routeName:
      return MaterialPageRoute(builder: (context) => const SplashView());
    case OnBoardingView.routeName:
      return MaterialPageRoute(builder: (context) => const OnBoardingView());
    case LoginView.routeName:
      return MaterialPageRoute(builder: (context) => const LoginView());
    case SignupView.routeName:
      return MaterialPageRoute(builder: (context) => const SignupView());
    case HomeView.routeName:
      return MaterialPageRoute(builder: (context) => const HomeView());
    //  case BestSellingView.routeName:
    //   return MaterialPageRoute(builder: (context) => const BestSellingView());
    

    default:
      return MaterialPageRoute(
        builder:
            (context) =>
                const Scaffold(body: Center(child: Text('Page not found'))),
      );
  }
}
