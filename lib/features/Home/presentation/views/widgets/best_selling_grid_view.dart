import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruithub/core/cubits/product_cubit/products_cubit.dart';
import 'package:fruithub/core/utils/app_colors.dart';
import 'package:fruithub/core/utils/app_text_styles.dart';
import 'package:fruithub/core/widgets/fruit_item.dart';
import 'package:fruithub/features/Home/presentation/cubits/home_cubit/home_cubit.dart';

class BestSellingGridView extends StatelessWidget {
  const BestSellingGridView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductsCubit, ProductsState>(
      builder: (context, state) {
        if (state is ProductsLoading || state is ProductsInitial) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 32),
              child: CircularProgressIndicator(color: AppColors.primaryColor),
            ),
          );
        }

        if (state is ProductsFailure) {
          return Center(
            child: Column(
              children: [
                Text(state.errorMessage, textAlign: TextAlign.center),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed:
                      () =>
                          context
                              .read<ProductsCubit>()
                              .getBestSellingProducts(),
                  child: const Text('إعادة المحاولة'),
                ),
              ],
            ),
          );
        }

        if (state is! ProductsSuccess) {
          return const SizedBox.shrink();
        }

        final products = state.products;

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
                    onAddToCart: () async {
                      final message =
                          await context.read<HomeCubit>().addToCart(product.id);
                      if (message != null && context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(message)),
                        );
                      }
                    },
                  );
                },
              ),
          ],
        );
      },
    );
  }
}
