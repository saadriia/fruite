import 'package:flutter/material.dart';

import 'splash_view_body.dart';
//import 'package:fruite_hub_demo/features/splash/presentaion/views/splash_view_body.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});
  static const String routeName = 'splash';
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(child: SplashViewBody()),
    );
  }
}
