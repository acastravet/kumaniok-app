import 'package:equatable/equatable.dart';

class Listing extends Equatable {
  const Listing({
    required this.id,
    required this.title,
    required this.description,
    this.price,
    this.imageUrl,
    this.categoryId,
    this.categoryName,
    this.ownerId,
    this.locationLat,
    this.locationLng,
    this.createdAt,
  });

  final String id;
  final String title;
  final String description;
  final double? price;
  final String? imageUrl;
  final String? categoryId;
  final String? categoryName;
  final String? ownerId;
  final double? locationLat;
  final double? locationLng;
  final DateTime? createdAt;

  @override
  List<Object?> get props =>
      [id, title, description, price, imageUrl, categoryId, ownerId];
}
