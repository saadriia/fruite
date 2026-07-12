import 'package:dartz/dartz.dart';
import 'dart:developer';
import 'package:fruithub/core/errors/Failures.dart';
import 'package:fruithub/core/models/product_model.dart';
import 'package:fruithub/core/services/databaseservice.dart';
import 'package:fruithub/core/utils/backend_endpoint.dart';
import 'package:fruithub/core/entities/product_entity.dart';
import 'package:fruithub/core/repos/product_repo/product_repo.dart';

class ProductRepoImpl extends ProductRepo {
  final DatabaseService databaseService;

  ProductRepoImpl({required this.databaseService});

  @override
  Future<Either<Failure, List<ProductEntity>>> getBestSellingProduct() async {
    try {
      final data = await databaseService.getCollection(
        path: BackendEndpoint.getProducts,
      );

      final products =
          data
              .map((e) => ProductModel.fromJson(e, docId: e['id']?.toString()))
              .toList()
            ..sort((a, b) => b.sellingCount.compareTo(a.sellingCount));
      return right(products);
    } catch (e) {
      log('ProductRepoImpl.getBestSellingProduct: $e');
      return left(ServerFailure('Failed to get best selling products'));
    }
  }

  @override
  Future<void> addProduct(ProductEntity product) {
    // TODO: implement addProduct
    throw UnimplementedError();
  }

  @override
  Future<void> deleteProduct(String id) {
    // TODO: implement deleteProduct
    throw UnimplementedError();
  }

  @override
  Future<ProductEntity> getProductById(String id) {
    // TODO: implement getProductById
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> getProducts() async {
    try {
      final data = await databaseService.getCollection(
        path: BackendEndpoint.getProducts,
      );

      List<ProductEntity> products =
          data
              .map((e) => ProductModel.fromJson(e, docId: e['id']?.toString()))
              .toList();
      return right(products);
    } catch (e) {
      log('ProductRepoImpl.getProducts: $e');
      return left(ServerFailure('Failed to get products'));
    }
  }

  @override
  Future<void> updateProduct(ProductEntity product) {
    // TODO: implement updateProduct
    throw UnimplementedError();
  }
}
