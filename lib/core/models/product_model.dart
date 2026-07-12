import 'package:fruithub/core/entities/product_entity.dart';

class ProductModel extends ProductEntity {
  const ProductModel({
    required super.id,
    required super.name,
    required super.price,
    required super.code,
    required super.description,
    required super.imageUrl,
    required super.isFeatured,
    required super.createdAt,
    super.sellingCount = 0,
  });

  factory ProductModel.fromEntity(ProductEntity entity) {
    return ProductModel(
      id: entity.id,
      name: entity.name,
      price: entity.price,
      code: entity.code,
      description: entity.description,
      imageUrl: entity.imageUrl,
      isFeatured: entity.isFeatured,
      createdAt: entity.createdAt,
      sellingCount: entity.sellingCount,
    );
  }

  factory ProductModel.fromJson(Map<String, dynamic> json, {String? docId}) {
    return ProductModel(
      id: docId ?? json['id']?.toString() ?? '',
      name:
          json['name'] as String? ??
          json['name_ar'] as String? ??
          json['nameAr'] as String? ??
          '',
      price: _parsePrice(json['price']),
      code:
          json['code'] as String? ??
          json['unit'] as String? ??
          json['unit_ar'] as String? ??
          'الكيلو',
      description: json['description'] as String? ?? '',
      imageUrl:
          json['imageUrl'] as String? ??
          json['image_url'] as String? ??
          json['image'] as String? ??
          '',
      isFeatured:
          json['isFeatured'] as bool? ??
          json['is_featured'] as bool? ??
          json['is_best_seller'] as bool? ??
          false,
      sellingCount:
          (json['sellingCount'] as num? ??
                  json['selling_count'] as num? ??
                  json['sales_count'] as num? ??
                  0)
              .toInt(),
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'].toString()) ?? DateTime.now()
          : (json['createdAt'] != null
              ? DateTime.tryParse(json['createdAt'].toString()) ?? DateTime.now()
              : DateTime.now()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'price': price,
      'code': code,
      'description': description,
      'imageUrl': imageUrl,
      'isFeatured': isFeatured,
      'sellingCount': sellingCount,
      'created_at': createdAt.toIso8601String(),
    };
  }

  static double _parsePrice(dynamic value) {
    if (value is num) return value.toDouble();
    return double.tryParse(value?.toString() ?? '') ?? 0;
  }
}
