import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fruithub/core/entities/product_entity.dart';
import 'package:fruithub/core/repos/product_repo/product_repo.dart';

part 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  ProductsCubit(this.productsRepo) : super(ProductsInitial());
  final ProductRepo productsRepo;
  List<ProductEntity> _products = [];

  //final FetchAllProductsUseCase fetchAllProductsUseCase = getIt.get<FetchAllProductsUseCase>();

  Future<void> getProducts() async {
    emit(ProductsLoading());
    final result = await productsRepo.getProducts();
    result.fold(
      (failure) => emit(ProductsFailure(failure.message)),
      (products) {
        _products = products;
        emit(ProductsSuccess(products: products));
      },
    );
  }

  //
  Future<void> getBestSellingProducts() async {
    emit(ProductsLoading());
    final result = await productsRepo.getBestSellingProduct();
    result.fold(
      (failure) => emit(ProductsFailure(failure.message)),
      (products) {
        _products = products;
        emit(ProductsSuccess(products: products));
      },
    );
  }

  void searchProducts(String query) {
    final trimmedQuery = query.trim();
    if (trimmedQuery.isEmpty) {
      emit(ProductsSuccess(products: _products));
      return;
    }

    final filteredProducts =
        _products
            .where(
              (product) =>
                  product.name.toLowerCase().contains(
                    trimmedQuery.toLowerCase(),
                  ) ||
                  product.code.toLowerCase().contains(
                    trimmedQuery.toLowerCase(),
                  ),
            )
            .toList();

    emit(ProductsSuccess(products: filteredProducts));
  }

  // }
}
