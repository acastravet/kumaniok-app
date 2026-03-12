/// DTO for search request (AI-parsed or from UI filters).
class SearchRequest {
  SearchRequest({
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

  Map<String, dynamic> toJson() => {
        if (category != null) 'category': category,
        if (rooms != null) 'rooms': rooms,
        if (latitude != null) 'latitude': latitude,
        if (longitude != null) 'longitude': longitude,
        if (radiusKm != null) 'radiusKm': radiusKm,
        if (minPrice != null) 'minPrice': minPrice,
        if (maxPrice != null) 'maxPrice': maxPrice,
        if (query != null) 'query': query,
        'page': page,
        'size': size,
      };
}
