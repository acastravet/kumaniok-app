import '../../../../core/errors/app_failure.dart';
import '../../domain/entities/listing.dart';
import '../../domain/repositories/listing_repository.dart';
import '../datasources/listing_remote_data_source.dart';
import '../models/listing_model.dart';

class ListingRepositoryImpl implements ListingRepository {
  ListingRepositoryImpl({required ListingRemoteDataSource remote})
      : _remote = remote;

  final ListingRemoteDataSource _remote;

  static List<Listing> _parseContent(dynamic content) {
    if (content is! List) return [];
    return content
        .map<Listing>(
            (e) => (ListingModel.fromJson(e as Map<String, dynamic>)).toEntity())
        .toList();
  }

  @override
  Future<PagedListings> getListings({
    int page = 0,
    int size = 20,
    String? categoryId,
  }) async {
    final data = await _remote.getListings(
      page: page,
      size: size,
      categoryId: categoryId,
    );
    final content = data['content'] as List<dynamic>? ?? [];
    return PagedListings(
      content: _parseContent(content),
      page: (data['page'] as int?) ?? page,
      size: (data['size'] as int?) ?? size,
      totalElements: (data['totalElements'] as int?) ?? 0,
    );
  }

  @override
  Future<Listing> getListingById(String id) async {
    final data = await _remote.getListingById(id);
    return ListingModel.fromJson(data).toEntity();
  }

  @override
  Future<PagedListings> search(SearchParams params) async {
    final body = <String, dynamic>{
      'page': params.page,
      'size': params.size,
      if (params.category != null) 'category': params.category,
      if (params.rooms != null) 'rooms': params.rooms,
      if (params.latitude != null) 'latitude': params.latitude,
      if (params.longitude != null) 'longitude': params.longitude,
      if (params.radiusKm != null) 'radiusKm': params.radiusKm,
      if (params.minPrice != null) 'minPrice': params.minPrice,
      if (params.maxPrice != null) 'maxPrice': params.maxPrice,
      if (params.query != null) 'query': params.query,
    };
    final data = await _remote.search(body);
    final content = data['content'] as List<dynamic>? ?? [];
    return PagedListings(
      content: _parseContent(content),
      page: (data['page'] as int?) ?? params.page,
      size: (data['size'] as int?) ?? params.size,
      totalElements: (data['totalElements'] as int?) ?? 0,
    );
  }

  @override
  Future<List<Listing>> findNearby({
    required double latitude,
    required double longitude,
    int radiusKm = 10,
    int limit = 50,
  }) async {
    final models = await _remote.findNearby(
      latitude: latitude,
      longitude: longitude,
      radiusKm: radiusKm,
      limit: limit,
    );
    return models.map((m) => m.toEntity()).toList();
  }
}
