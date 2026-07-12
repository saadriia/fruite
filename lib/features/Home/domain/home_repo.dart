import 'package:dartz/dartz.dart';
import 'package:fruithub/core/errors/Failures.dart';
import 'package:fruithub/features/Home/domain/entities/banner_entity.dart';
import 'package:fruithub/features/Home/domain/entities/product_entity.dart';
import 'package:fruithub/features/auth/domain/entities/user_entity.dart';

abstract class HomeRepo {
  Future<Either<Failure, UserEntity>> getCurrentUser();
  Future<Either<Failure, List<BannerEntity>>> getBanners();
  Future<Either<Failure, List<ProductEntity>>> getBestSellerProducts();
  Future<Either<Failure, List<ProductEntity>>> searchProducts(String query);
  Future<Either<Failure, void>> addToCart({required String productId});
}
