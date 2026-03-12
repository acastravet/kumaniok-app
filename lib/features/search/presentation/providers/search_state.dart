import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../listings/domain/entities/listing.dart';

part 'search_state.freezed.dart';

@freezed
class SearchState with _$SearchState {
  const SearchState._();
  const factory SearchState.initial() = _Initial;
  const factory SearchState.loading() = _Loading;
  const factory SearchState.success(List<Listing> results) = _Success;
  const factory SearchState.error(String message) = _Error;
}
