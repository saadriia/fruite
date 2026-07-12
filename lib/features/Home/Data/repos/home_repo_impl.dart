import 'package:dartz/dartz.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:fruithub/core/errors/Failures.dart';
import 'package:fruithub/core/services/databaseservice.dart';
import 'package:fruithub/core/utils/backend_endpoint.dart';
import 'package:fruithub/features/Home/Data/models/banner_model.dart';
import 'package:fruithub/features/Home/Data/models/product_model.dart';
import 'package:fruithub/features/Home/domain/entities/banner_entity.dart';
import 'package:fruithub/features/Home/domain/entities/product_entity.dart';
import 'package:fruithub/features/Home/domain/home_repo.dart';
import 'package:fruithub/features/auth/domain/entities/user_entity.dart';
import 'package:fruithub/features/auth/Data/models/user_model.dart';
import 'dart:developer';

class HomeRepoImpl implements HomeRepo {
  final DatabaseService databaseService;

  HomeRepoImpl({required this.databaseService});

  @override
  Future<Either<Failure, UserEntity>> getCurrentUser() async {
    try {
      final currentUser = Supabase.instance.client.auth.currentUser;
      if (currentUser == null) {
        return Left(ServerFailure('يجب تسجيل الدخول أولاً'));
      }
      final uid = currentUser.id;
      final userMap = await databaseService.getData(
        path: BackendEndpoint.getUsersData,
        documentId: uid,
      );

      if (userMap == null) {
        // Self-healing: create the user record if it doesn't exist in public.users yet (OAuth flow callback)
        final userEntity = UserEntity(
          email: currentUser.email ?? '',
          name: currentUser.userMetadata?['full_name'] ?? currentUser.userMetadata?['name'] ?? '',
          uId: uid,
        );
        await databaseService.addData(
          path: BackendEndpoint.getUsersData,
          data: userEntity.toMap(),
          documentId: uid,
        );
        return Right(userEntity);
      }

      return Right(UserModel.fromMap(Map<String, dynamic>.from(userMap)));
    } catch (e) {
      log('HomeRepoImpl.getCurrentUser: $e');
      return Left(ServerFailure('فشل في جلب بيانات المستخدم'));
    }
  }

  @override
  Future<Either<Failure, List<BannerEntity>>> getBanners() async {
    try {
      final data = await databaseService.getCollection(
        path: BackendEndpoint.getBanners,
        orderByField: 'order',
      );
      if (data.isEmpty) return Right(_defaultBanners());
      return Right(
        data
            .map((json) => BannerModel.fromJson(json, docId: json['id']))
            .toList(),
      );
    } catch (e) {
      log('HomeRepoImpl.getBanners: $e');
      return Right(_defaultBanners());
    }
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> getBestSellerProducts() async {
    try {
      final data = await databaseService.getCollection(
        path: BackendEndpoint.getProducts,
        whereField: 'is_best_seller',
        whereValue: true,
      );
      if (data.isEmpty) return Right(_defaultProducts());
      return Right(
        data
            .map((json) => ProductModel.fromJson(json, docId: json['id']))
            .toList(),
      );
    } catch (e) {
      log('HomeRepoImpl.getBestSellerProducts: $e');
      return Right(_defaultProducts());
    }
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> searchProducts(
    String query,
  ) async {
    try {
      if (query.trim().isEmpty) {
        return getBestSellerProducts();
      }
      final data = await databaseService.getCollection(
        path: BackendEndpoint.getProducts,
      );
      final products =
          data
              .map((json) => ProductModel.fromJson(json, docId: json['id']))
              .where((p) => p.nameAr.contains(query.trim()))
              .toList();
      return Right(products);
    } catch (e) {
      log('HomeRepoImpl.searchProducts: $e');
      return Left(ServerFailure('فشل في البحث عن المنتجات'));
    }
  }

  @override
  Future<Either<Failure, void>> addToCart({required String productId}) async {
    try {
      final uid = Supabase.instance.client.auth.currentUser?.id;
      if (uid == null) {
        return Left(ServerFailure('يجب تسجيل الدخول لإضافة منتج للسلة'));
      }
      await databaseService.setSubDocument(
        path:
            '${BackendEndpoint.getUsersData}/$uid/${BackendEndpoint.userCart}',
        docId: productId,
        data: {
          'product_id': productId,
          'quantity': 1,
          'added_at': DateTime.now().toIso8601String(),
        },
        merge: true,
      );
      return const Right(null);
    } catch (e) {
      log('HomeRepoImpl.addToCart: $e');
      return Left(ServerFailure('فشل في إضافة المنتج للسلة'));
    }
  }

  List<BannerEntity> _defaultBanners() {
    return const [
      BannerEntity(
        id: '1',
        title: 'عروض العيد',
        discount: 'خصم 25%',
        imageUrl: '',
      ),
      BannerEntity(
        id: '2',
        title: 'فواكه طازجة',
        discount: 'خصم 15%',
        imageUrl: '',
      ),
    ];
  }

  List<ProductEntity> _defaultProducts() {
    return const [
      ProductEntity(
        id: '1',
        nameAr: 'فراولة',
        price: 30,
        unit: 'الكيلو',
        imageUrl: '',
        isBestSeller: true,
      ),
      ProductEntity(
        id: '2',
        nameAr: 'بطيخ',
        price: 25,
        unit: 'الكيلو',
        imageUrl: '',
        isBestSeller: true,
      ),
      ProductEntity(
        id: '3',
        nameAr: 'أفوكادو',
        price: 45,
        unit: 'الكيلو',
        imageUrl: '',
        isBestSeller: true,
      ),
      ProductEntity(
        id: '4',
        nameAr: 'أناناس',
        price: 35,
        unit: 'الكيلو',
        imageUrl: '',
        isBestSeller: true,
      ),
    ];
  }
}
