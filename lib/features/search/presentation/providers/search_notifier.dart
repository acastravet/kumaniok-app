import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../listings/domain/entities/listing.dart';
import '../../../listings/domain/repositories/listing_repository.dart';
import '../../../listings/data/datasources/listing_remote_data_source.dart';
import '../../../listings/data/repositories/listing_repository_impl.dart';
import '../../../auth/presentation/providers/auth_notifier.dart';
import 'search_state.dart';

final searchListingRepositoryProvider = Provider<ListingRepository>((ref) {
  final dio = ref.watch(dioClientProvider);
  final ds = ListingRemoteDataSource(dio: dio);
  return ListingRepositoryImpl(remote: ds);
});

final searchNotifierProvider =
    StateNotifierProvider<SearchNotifier, SearchState>((ref) {
  final repo = ref.watch(searchListingRepositoryProvider);
  final listingDs = ListingRemoteDataSource(dio: ref.read(dioClientProvider));
  return SearchNotifier(repository: repo, listingRemote: listingDs);
});

class SearchNotifier extends StateNotifier<SearchState> {
  SearchNotifier({
    required ListingRepository repository,
    required ListingRemoteDataSource listingRemote,
  })  : _repository = repository,
        _listingRemote = listingRemote,
        super(const SearchState.initial());

  final ListingRepository _repository;
  final ListingRemoteDataSource _listingRemote;

  List<Listing> _lastResults = [];

  /// 1) POST /search/ai-parse with natural language
  /// 2) Build SearchParams from response
  /// 3) Call repository.search(SearchParams) → GET /listings/search
  Future<void> searchWithAi(String query, {double? lat, double? lng}) async {
    if (query.trim().isEmpty) {
      state = const SearchState.initial();
      return;
    }
    state = const SearchState.loading();
    try {
      final parsed = await _listingRemote.aiParseQuery(query);
      final params = SearchParams(
        category: parsed['category'] as String?,
        rooms: (parsed['rooms'] as num?)?.toInt(),
        latitude: (parsed['latitude'] as num?)?.toDouble() ?? lat,
        longitude: (parsed['longitude'] as num?)?.toDouble() ?? lng,
        radiusKm: (parsed['radiusKm'] as num?)?.toInt(),
        minPrice: (parsed['minPrice'] as num?)?.toDouble(),
        maxPrice: (parsed['maxPrice'] as num?)?.toDouble(),
        query: parsed['query'] as String? ?? query,
        page: 0,
        size: AppConstants.defaultPageSize,
      );
      final paged = await _repository.search(params);
      _lastResults = paged.content;
      state = SearchState.success(paged.content);
    } catch (e) {
      state = SearchState.error(e.toString().replaceFirst('Exception: ', ''));
    }
  }

  /// Direct structured search (e.g. from filter UI).
  Future<void> searchStructured(SearchParams params) async {
    state = const SearchState.loading();
    try {
      final paged = await _repository.search(params);
      _lastResults = paged.content;
      state = SearchState.success(paged.content);
    } catch (e) {
      state = SearchState.error(e.toString().replaceFirst('Exception: ', ''));
    }
  }

  void clear() {
    state = const SearchState.initial();
    _lastResults = [];
  }

  List<Listing> get lastResults => _lastResults;
}
