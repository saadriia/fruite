import 'package:fruithub/features/Home/domain/entities/banner_entity.dart';

class BannerModel extends BannerEntity {
  const BannerModel({
    required super.id,
    required super.title,
    required super.discount,
    required super.imageUrl,
    super.ctaText,
  });

  factory BannerModel.fromJson(Map<String, dynamic> json, {String? docId}) {
    return BannerModel(
      id: docId ?? json['id'] ?? '',
      title: json['title'] ?? '',
      discount: json['discount'] ?? '',
      imageUrl: json['image_url'] ?? '',
      ctaText: json['cta_text'] ?? 'تسوق الآن',
    );
  }
}
