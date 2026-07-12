import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fruithub/features/Home/domain/entities/banner_entity.dart';
import 'package:fruithub/features/Home/domain/entities/product_entity.dart';
import 'package:fruithub/features/Home/domain/home_repo.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this.homeRepo) : super(const HomeInitial());

  final HomeRepo homeRepo;
  List<ProductEntity> _allProducts = [];

  Future<void> loadHomeData() async {
    emit(const HomeLoading());

    final userResult = await homeRepo.getCurrentUser();
    final bannersResult = await homeRepo.getBanners();
    final productsResult = await homeRepo.getBestSellerProducts();

    final userName = userResult.fold((_) => 'مستر ابو اياد', (user) => user.name);
    final banners = bannersResult.fold((_) => <BannerEntity>[], (b) => b);
    final products = productsResult.fold((_) => <ProductEntity>[], (p) => p);

    _allProducts = products;

    emit(
      HomeLoaded(
        userName: userName.isNotEmpty ? userName : 'مستخدم',
        banners: banners,
        products: products,
      ),
    );
  }

  Future<void> searchProducts(String query) async {
    if (state is! HomeLoaded) return;
    final current = state as HomeLoaded;

    if (query.trim().isEmpty) {
      emit(current.copyWith(products: _allProducts, searchQuery: ''));
      return;
    }

    final result = await homeRepo.searchProducts(query);
    result.fold(
      (failure) => emit(
        current.copyWith(
          products:
              _allProducts
                  .where((p) => p.nameAr.contains(query.trim()))
                  .toList(),
          searchQuery: query,
        ),
      ),
      (products) =>
          emit(current.copyWith(products: products, searchQuery: query)),
    );
  }

  Future<String?> addToCart(String productId) async {
    final result = await homeRepo.addToCart(productId: productId);
    return result.fold(
      (failure) => failure.message,
      (_) => 'تمت إضافة المنتج للسلة',
    );
  }
}
