import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fruithub/core/helpers/shared_preferences_singleton.dart';
import 'package:fruithub/core/utils/app_text_styles.dart';
import 'package:fruithub/features/auth/presentation/views/login_view.dart';

class PageViewItems extends StatelessWidget {
  const PageViewItems({
    super.key,
    required this.image,
    required this.backgroundImage,
    required this.subtitle,
    required this.title,
    required this.isVidible,
  });
  final String image, backgroundImage;
  final String subtitle;
  final title;
  final bool isVidible;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: MediaQuery.of(context).size.height * 0.5,

          child: Stack(
            children: [
              Positioned.fill(
                child: SvgPicture.asset(backgroundImage, fit: BoxFit.fill),
              ),

              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: SvgPicture.asset(image),
              ),

              Visibility(
                visible: isVidible,

                child: GestureDetector(
                  onTap: () {
                    Prefs.setBool('isOnBoardingViewSeen', true);
                    Navigator.of(
                      context,
                    ).pushReplacementNamed(LoginView.routeName);
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(32),

                    child: Text(
                      'تخطي',
                      style: TextStyles.regular13.copyWith(
                        color: const Color.fromARGB(255, 0, 11, 12),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        title,
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 37),
          child: Text(
            subtitle,
            // style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
            style: TextStyles.semiBold13.copyWith(
              color: const Color(0xFF4E5456),
            ),
          ),
        ),
      ],
    );
  }
}
