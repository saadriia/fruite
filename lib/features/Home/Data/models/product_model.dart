import 'package:fruithub/features/Home/domain/entities/product_entity.dart';

class ProductModel extends ProductEntity {
  const ProductModel({
    required super.id,
    required super.nameAr,
    required super.price,
    required super.unit,
    required super.imageUrl,
    super.isBestSeller,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json, {String? docId}) {
    return ProductModel(
      id: docId ?? json['id'] ?? '',
      nameAr: json['name_ar'] ?? '',
      price:
          (json['price'] is int)
              ? (json['price'] as int).toDouble()
              : (json['price'] ?? 0).toDouble(),
      unit: json['unit'] ?? 'الكيلو',
      imageUrl: json['image_url'] ?? '',
      isBestSeller: json['is_best_seller'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name_ar': nameAr,
      'price': price,
      'unit': unit,
      'image_url': imageUrl,
      'is_best_seller': isBestSeller,
    };
  }
}
