import 'package:flutter/material.dart';
import 'package:fruithub/core/entities/product_entity.dart';
import 'package:fruithub/core/utils/app_text_styles.dart';
import 'package:fruithub/core/widgets/fruit_item.dart';

class BestSellersSection extends StatelessWidget {
  const BestSellersSection({
    super.key,
    required this.products,
    this.onAddToCart,
  });

  final List<ProductEntity> products;
  final void Function(String productId)? onAddToCart;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'المزيد',
              style: TextStyles.regular13.copyWith(
                color: const Color(0xFF949D9E),
              ),
            ),
            Text('الأكثر مبيعًا', style: TextStyles.bold16),
          ],
        ),
        const SizedBox(height: 16),
        if (products.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 32),
            child: Center(child: Text('لا توجد منتجات')),
          )
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 0.75,
            ),
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];
              return FruitItem(
                product: product,
                onAddToCart: () => onAddToCart?.call(product.id),
              );
            },
          ),
      ],
    );
  }
}
