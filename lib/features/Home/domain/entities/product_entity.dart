class ProductEntity {
  final String id;
  final String nameAr;
  final double price;
  final String unit;
  final String imageUrl;
  final bool isBestSeller;

  const ProductEntity({
    required this.id,
    required this.nameAr,
    required this.price,
    required this.unit,
    required this.imageUrl,
    this.isBestSeller = false,
  });
}
