import 'package:dartz/dartz.dart';
import 'package:fruithub/core/errors/Failures.dart';
import 'package:fruithub/core/entities/product_entity.dart';

abstract class ProductRepo {
  Future<Either<Failure, List<ProductEntity>>> getProducts();
  Future<ProductEntity> getProductById(String id);
  Future<void> addProduct(ProductEntity product);
  Future<void> updateProduct(ProductEntity product);
  Future<void> deleteProduct(String id);
  Future<Either<Failure, List<ProductEntity>>> getBestSellingProduct();
}
