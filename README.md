# Kumaniok – Marketplace App

Flutter 3 marketplace app (Vinted-style) with **Clean Architecture**, **Riverpod**, **GoRouter**, and **Dio**. Connects to the [saas-borrow-platform](https://github.com/acastravet/saas-borrow-platform) backend.

## Stack

- **Flutter 3** · **Riverpod** (state) · **GoRouter** (routing) · **Dio** (HTTP)
- **Freezed + JsonSerializable** · **Flutter Secure Storage** (JWT)
- **Geolocator** (geo search) · **google_maps_flutter** (map, optional)

## Project structure

```
lib/
├── core/
│   ├── network/       # dio_client, auth_interceptor
│   ├── errors/        # AppFailure
│   ├── constants/    # API, storage, app constants
│   └── router/       # GoRouter config
├── features/
│   ├── auth/         # data · domain · presentation (login, JWT)
│   ├── listings/     # listing list, detail, repository
│   ├── search/       # AI-parse search + geo, debounce
│   ├── map/          # nearby listings
│   ├── home/         # home + pagination
│   └── profile/      # profile, my listings, favorites
├── shared/
│   └── widgets/      # ListingCard, skeletons
└── main.dart
```

## Setup

1. **Flutter SDK** (3.x):

   ```bash
   flutter pub get
   ```

2. **Regenerate Freezed/JSON** (after changing models):

   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

3. **API base URL**  
   Default: `http://localhost:8080/api`. Override with:

   ```bash
   flutter run --dart-define=API_BASE_URL=https://your-api.com/api
   ```

4. **Run:**

   ```bash
   flutter run
   ```

## Features

- **Auth**: Login → JWT in secure storage → `AuthInterceptor` on Dio.
- **Listings**: Paginated list, detail screen, repository + remote data source.
- **Search**: Natural language → `POST /search/ai-parse` → structured `POST /listings/search`; 300 ms debounce; optional lat/lng from Geolocator.
- **Map**: Nearby listings via `/listings/nearby` (fallback lat/lng if no permission).
- **Profile**: Sign in / sign out, placeholders for “My listings” and “Favorites”.

## Backend

Ensure the Spring Boot API is running and exposes:

- `POST /auth/login`, `GET /auth/me`
- `GET /listings`, `GET /listings/:id`, `POST /listings/search`, `GET /listings/nearby`
- `POST /search/ai-parse` (optional, for natural-language search)

Adjust paths in `lib/core/constants/api_constants.dart` to match your API.

## Testing

- Unit tests: repositories (mock Dio), notifiers.
- Widget tests: search bar, listing card.
- Integration test: login flow.

## Later

- Push notifications (e.g. Firebase)
- Deep linking
- Image compression / background upload
- Favorites and “recently viewed” persistence (e.g. Hive/Isar)
