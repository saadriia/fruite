import 'package:equatable/equatable.dart';

class ProductEntity extends Equatable {
  final String id;
  final String name;
  final double price;
  final String code;
  final String description;
  final String imageUrl;
  final bool isFeatured;
  final DateTime createdAt;
  final int sellingCount;

  const ProductEntity({
    required this.id,
    required this.name,
    required this.price,
    required this.code,
    required this.description,
    required this.imageUrl,
    required this.isFeatured,
    required this.createdAt,
    this.sellingCount = 0,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        price,
        code,
        description,
        imageUrl,
        isFeatured,
        createdAt,
        sellingCount,
      ];
}
