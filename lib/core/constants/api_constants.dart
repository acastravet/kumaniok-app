/// API base URL – switch per environment (dev/staging/prod).
class ApiConstants {
  ApiConstants._();

  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://localhost:8080/api',
  );

  static const String loginPath = '/auth/login';
  static const String registerPath = '/auth/register';
  static const String mePath = '/auth/me';
  static const String refreshPath = '/auth/refresh';

  static const String listingsPath = '/listings';
  static const String listingByIdPath = '/listings';
  static const String searchPath = '/listings/search';
  static const String nearbyPath = '/listings/nearby';
  static const String searchAiParsePath = '/search/ai-parse';

  static const String categoriesPath = '/categories';
  static const String categoryFiltersPath = '/categories';
}

/// Storage keys (e.g. FlutterSecureStorage).
class StorageConstants {
  StorageConstants._();

  static const String jwtKey = 'jwt';
  static const String refreshTokenKey = 'refresh_token';
  static const String userIdKey = 'user_id';
}

/// Search / UX tuning.
class AppConstants {
  AppConstants._();

  static const int searchDebounceMs = 300;
  static const int defaultPageSize = 20;
  static const int defaultNearbyRadiusKm = 10;
}
