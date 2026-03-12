import 'package:dio/dio.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/errors/app_failure.dart';
import '../models/listing_model.dart';

class ListingRemoteDataSource {
  ListingRemoteDataSource({required Dio dio}) : _dio = dio;

  final Dio _dio;

  Future<Map<String, dynamic>> getListings({
    int page = 0,
    int size = 20,
    String? categoryId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiConstants.listingsPath,
      queryParameters: {
        'page': page,
        'size': size,
        if (categoryId != null) 'categoryId': categoryId,
      },
    );
    final data = response.data;
    if (data == null) throw const ServerFailure('No data');
    return data;
  }

  Future<Map<String, dynamic>> getListingById(String id) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '${ApiConstants.listingByIdPath}/$id',
    );
    final data = response.data;
    if (data == null) throw const ServerFailure('No data');
    return data;
  }

  /// POST /listings/search with structured filters (from AI parse or UI).
  Future<Map<String, dynamic>> search(Map<String, dynamic> body) async {
    final response = await _dio.post<Map<String, dynamic>>(
      ApiConstants.searchPath,
      data: body,
    );
    final data = response.data;
    if (data == null) throw const ServerFailure('No data');
    return data;
  }

  /// POST /search/ai-parse – natural language → structured filters.
  Future<Map<String, dynamic>> aiParseQuery(String query) async {
    final response = await _dio.post<Map<String, dynamic>>(
      ApiConstants.searchAiParsePath,
      data: {'query': query},
    );
    final data = response.data;
    if (data == null) throw const ServerFailure('No data');
    return data;
  }

  Future<List<ListingModel>> findNearby({
    required double latitude,
    required double longitude,
    int radiusKm = 10,
    int limit = 50,
  }) async {
    final response = await _dio.get<dynamic>(
      ApiConstants.nearbyPath,
      queryParameters: {
        'lat': latitude,
        'lng': longitude,
        'radiusKm': radiusKm,
        'limit': limit,
      },
    );
    final list = response.data;
    if (list is! List) return [];
    return list
        .map<ListingModel>(
            (e) => ListingModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
