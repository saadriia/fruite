import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart' as svg;
import 'package:fruithub/core/utils/app_images.dart';
import 'package:fruithub/core/utils/app_text_styles.dart';
import 'package:fruithub/features/Home/domain/entities/banner_entity.dart';
import 'package:fruithub/features/Home/presentation/views/widgets/FeaturedItemButton.dart';

class BannerCard extends StatelessWidget {
  const BannerCard({super.key, required this.banner});

  final BannerEntity banner;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Stack(
          children: [
            Positioned(
              left: 0,
              bottom: 0,
              top: 0,
              right: MediaQuery.sizeOf(context).width * .4,
              child: _buildBannerImage(context),
            ),
            Container(
              width: MediaQuery.sizeOf(context).width * .5,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: svg.Svg(Assets.resourceImageFeaturedItemBackground),
                  fit: BoxFit.fill,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(right: 33),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 25),
                    Text(
                      banner.title,
                      style: TextStyles.regular13.copyWith(color: Colors.white),
                    ),
                    const Spacer(),
                    Text(
                      banner.discount,
                      style: TextStyles.bold19.copyWith(color: Colors.white),
                    ),
                    const SizedBox(height: 11),
                    FeaturedItemButton(onPressed: () {}),
                    const SizedBox(height: 29),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBannerImage(BuildContext context) {
    if (banner.imageUrl.isNotEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: Image.network(
          banner.imageUrl,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _defaultImage(),
        ),
      );
    }
    return _defaultImage();
  }

  Widget _defaultImage() {
    return SvgPicture.asset(
      Assets.resourceImagePageViewItem2Image,
      fit: BoxFit.fill,
    );
  }
}
