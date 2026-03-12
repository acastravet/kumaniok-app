import '../../../../core/errors/app_failure.dart';
import '../../domain/entities/listing.dart';

/// Paginated response from backend (adjust keys to match your API).
class PagedListings {
  PagedListings({
    required this.content,
    required this.page,
    required this.size,
    required this.totalElements,
  });

  final List<Listing> content;
  final int page;
  final int size;
  final int totalElements;

  bool get hasNext => (page + 1) * size < totalElements;
  int get nextPage => page + 1;
}

abstract class ListingRepository {
  Future<PagedListings> getListings({
    int page = 0,
    int size = 20,
    String? categoryId,
  });

  Future<Listing> getListingById(String id);

  Future<PagedListings> search(SearchParams params);

  Future<List<Listing>> findNearby({
    required double latitude,
    required double longitude,
    int radiusKm = 10,
    int limit = 50,
  });
}

class SearchParams {
  SearchParams({
    this.category,
    this.rooms,
    this.latitude,
    this.longitude,
    this.radiusKm,
    this.minPrice,
    this.maxPrice,
    this.query,
    this.page = 0,
    this.size = 20,
  });

  final String? category;
  final int? rooms;
  final double? latitude;
  final double? longitude;
  final int? radiusKm;
  final double? minPrice;
  final double? maxPrice;
  final String? query;
  final int page;
  final int size;
}
