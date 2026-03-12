import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/listing.dart';

part 'listing_model.freezed.dart';
part 'listing_model.g.dart';

@freezed
class ListingModel with _$ListingModel {
  const ListingModel._();
  const factory ListingModel({
    required String id,
    required String title,
    required String description,
    double? price,
    String? imageUrl,
    String? categoryId,
    String? categoryName,
    String? ownerId,
    double? locationLat,
    double? locationLng,
    @JsonKey(name: 'createdAt') DateTime? createdAt,
  }) = _ListingModel;

  factory ListingModel.fromJson(Map<String, dynamic> json) =>
      _$ListingModelFromJson(json);

  Listing toEntity() => Listing(
        id: id,
        title: title,
        description: description,
        price: price,
        imageUrl: imageUrl,
        categoryId: categoryId,
        categoryName: categoryName,
        ownerId: ownerId,
        locationLat: locationLat,
        locationLng: locationLng,
        createdAt: createdAt,
      );
}
