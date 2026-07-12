class BannerEntity {
  final String id;
  final String title;
  final String discount;
  final String imageUrl;
  final String ctaText;

  const BannerEntity({
    required this.id,
    required this.title,
    required this.discount,
    required this.imageUrl,
    this.ctaText = 'تسوق الآن',
  });
}
