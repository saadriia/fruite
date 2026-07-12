import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fruithub/core/entities/product_entity.dart';
import 'package:fruithub/core/utils/app_colors.dart';
import 'package:fruithub/core/utils/app_images.dart';
import 'package:fruithub/core/utils/app_text_styles.dart';

class FruitItem extends StatelessWidget {
  const FruitItem({
    super.key,
    required this.product,
    this.onAddToCart,
    this.onFavorite,
  });

  final ProductEntity product;
  final VoidCallback? onAddToCart;
  final VoidCallback? onFavorite;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF3F5F7),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 8,
            right: 8,
            child: GestureDetector(
              onTap: onFavorite,
              child: const Icon(
                Icons.favorite_border,
                size: 20,
                color: Color(0xFF949D9E),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 32, 12, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(child: Center(child: _buildProductImage())),
                const SizedBox(height: 8),
                Text(
                  product.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyles.bold16,
                  textAlign: TextAlign.right,
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    GestureDetector(
                      onTap: onAddToCart,
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: const BoxDecoration(
                          color: AppColors.primaryColor,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.add,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '${product.price.toInt()} جنيه / ${product.code}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyles.regular13.copyWith(
                          color: AppColors.secondaryColor,
                        ),
                        textAlign: TextAlign.right,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductImage() {
    if (product.imageUrl.isNotEmpty) {
      return Image.network(
        product.imageUrl,
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) => _fallbackImage(),
      );
    }
    return _fallbackImage();
  }

  Widget _fallbackImage() {
    return SvgPicture.asset(
      _productImageAsset(),
      fit: BoxFit.contain,
      height: 80,
      placeholderBuilder: (_) => const Icon(
        Icons.local_grocery_store,
        size: 48,
        color: Color(0xFF949D9E),
      ),
    );
  }

  String _productImageAsset() {
    switch (product.name) {
      case 'فراولة':
        return Assets.resourceImageFruitStrawberry;
      case 'بطيخ':
        return Assets.resourceImageFruitWatermelon;
      case 'أفوكادو':
        return Assets.resourceImageFruitAvocado;
      case 'أناناس':
        return Assets.resourceImageFruitPineapple;
      default:
        return Assets.resourceImageWatermelonTest;
    }
  }
}

