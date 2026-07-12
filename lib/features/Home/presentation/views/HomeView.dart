import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruithub/core/cubits/product_cubit/products_cubit.dart';
import 'package:fruithub/core/repos/product_repo/product_repo.dart';
import 'package:fruithub/core/services/Git_it_services.dart';
import 'package:fruithub/features/Home/domain/home_repo.dart';
import 'package:fruithub/features/Home/presentation/cubits/home_cubit/home_cubit.dart';
import 'package:fruithub/features/Home/presentation/views/widgets/HomeViewBody.dart';
import 'package:fruithub/features/Home/presentation/views/widgets/custom_bottom_nav_bar.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});
  static const String routeName = 'HomeView';

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int _currentTab = 0;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => HomeCubit(getIt<HomeRepo>())..loadHomeData(),
        ),
        BlocProvider(
          create:
              (context) =>
                  ProductsCubit(getIt<ProductRepo>())..getBestSellingProducts(),
        ),
      ],
      child: Scaffold(
        body: SafeArea(child: _buildPage()),
        bottomNavigationBar: CustomBottomNavBar(
          currentIndex: _currentTab,
          onTap: (index) => setState(() => _currentTab = index),
        ),
      ),
    );
  }

  Widget _buildPage() {
    switch (_currentTab) {
      case 1:
        return const ProductsPage();
      case 2:
        return const CartPage();
      case 3:
        return const ProfilePage();
      default:
        return const HomeViewBody();
    }
  }
}

class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'صفحة المنتجات',
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        textAlign: TextAlign.center,
      ),
    );
  }
}

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'صفحة السلة',
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        textAlign: TextAlign.center,
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'صفحة الملف الشخصي',
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        textAlign: TextAlign.center,
      ),
    );
  }
}
