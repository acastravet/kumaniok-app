// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

part of 'listing_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

abstract class _$ListingModel {
  const _$ListingModel();

  String get id;
  String get title;
  String get description;
  double? get price;
  String? get imageUrl;
  String? get categoryId;
  String? get categoryName;
  String? get ownerId;
  double? get locationLat;
  double? get locationLng;
  DateTime? get createdAt;
}

class _ListingModel extends ListingModel {
  const _ListingModel({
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
  }) : super._();

  @override
  final String id;
  @override
  final String title;
  @override
  final String description;
  @override
  final double? price;
  @override
  final String? imageUrl;
  @override
  final String? categoryId;
  @override
  final String? categoryName;
  @override
  final String? ownerId;
  @override
  final double? locationLat;
  @override
  final double? locationLng;
  @override
  final DateTime? createdAt;
}
