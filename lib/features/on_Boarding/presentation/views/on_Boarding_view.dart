import 'package:flutter/material.dart';

import 'widgets/OnBoardingViewBody.dart';

class OnBoardingView extends StatelessWidget {
  const OnBoardingView({super.key});
  static const routeName = 'OnBoardingView';
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: OnBoardingViewBody(),
      
      
    );
  }
}
