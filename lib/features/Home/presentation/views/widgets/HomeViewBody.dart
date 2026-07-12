import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruithub/core/cubits/product_cubit/products_cubit.dart';
import 'package:fruithub/core/utils/app_colors.dart';
import 'package:fruithub/core/widgets/search_text_field.dart';
import 'package:fruithub/features/Home/presentation/cubits/home_cubit/home_cubit.dart';
import 'package:fruithub/features/Home/presentation/views/widgets/banner_carousel.dart';
import 'package:fruithub/features/Home/presentation/views/widgets/best_selling_grid_view.dart';
import 'package:fruithub/features/Home/presentation/views/widgets/customHomeAppBar.dart'
    show customHomeAppBar;

class HomeViewBody extends StatefulWidget {
  const HomeViewBody({super.key});

  @override
  State<HomeViewBody> createState() => _HomeViewBodyState();
}

class _HomeViewBodyState extends State<HomeViewBody> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (state is HomeLoading || state is HomeInitial) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primaryColor),
          );
        }

        if (state is HomeFailure) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(state.message),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => context.read<HomeCubit>().loadHomeData(),
                  child: const Text('إعادة المحاولة'),
                ),
              ],
            ),
          );
        }

        if (state is! HomeLoaded) {
          return const SizedBox.shrink();
        }

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    const SizedBox(height: 16),
                    customHomeAppBar(userName: state.userName),
                    const SizedBox(height: 16),
                    SearchTextField(
                      controller: _searchController,
                      onChanged: (query) =>
                          context.read<ProductsCubit>().searchProducts(query),
                    ),
                    const SizedBox(height: 12),
                    BannerCarousel(banners: state.banners),
                    const SizedBox(height: 24),
                    const BestSellingGridView(),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
