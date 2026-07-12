import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fruithub/constance.dart';
import 'package:fruithub/core/helpers/shared_preferences_singleton.dart';
import 'package:fruithub/features/auth/presentation/views/login_view.dart';
import 'package:fruithub/features/Home/presentation/views/HomeView.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/utils/app_images.dart';
import '../../../on_Boarding/presentation/views/on_Boarding_view.dart';

class SplashViewBody extends StatefulWidget {
  const SplashViewBody({super.key});

  @override
  State<SplashViewBody> createState() => _SplashViewBodyState();
}

class _SplashViewBodyState extends State<SplashViewBody> {
  @override
  void initState() {
    excuteNavigation();
    super.initState();
  }

  void excuteNavigation() {
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;

      final user = Supabase.instance.client.auth.currentUser;
      if (user != null) {
        Navigator.pushReplacementNamed(context, HomeView.routeName);
        return;
      }

      final isOnBoardingViewSeen = Prefs.getBool(kIsOnBoardingViewSeen);
      if (isOnBoardingViewSeen) {
        Navigator.pushReplacementNamed(context, LoginView.routeName);
      } else {
        Navigator.pushReplacementNamed(context, OnBoardingView.routeName);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      child: Stack(
        children: [
          // Background purple element
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: SvgPicture.asset(
              Assets.resourceImagePuppels,
              fit: BoxFit.fill,
              width: MediaQuery.of(context).size.width,
            ),
          ),
          // Plant element
          Positioned(
            top: 0,
            left: 0,
            child: SvgPicture.asset(
              Assets.resourceImagePlant,
              height: MediaQuery.of(context).size.height * 0.3,
            ),
          ),
          // Center logo
          Center(
            child: SvgPicture.asset(
              Assets.resourceImageLogo,
              height: MediaQuery.of(context).size.height * 0.2,
            ),
          ),
        ],
      ),
    );
  }
}
