// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

part of 'search_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

abstract class _$SearchState {
  const _$SearchState();

  SearchState get _value => this as SearchState;

  R when<R>({
    required R Function() initial,
    required R Function() loading,
    required R Function(List<Listing> results) success,
    required R Function(String message) error,
  }) {
    if (this is _Initial) return initial();
    if (this is _Loading) return loading();
    if (this is _Success) return success((this as _Success).results);
    return error((this as _Error).message);
  }

  R maybeWhen<R>({
    R Function()? initial,
    R Function()? loading,
    R Function(List<Listing> results)? success,
    R Function(String message)? error,
    required R Function() orElse,
  }) {
    if (this is _Initial) return (initial ?? orElse)();
    if (this is _Loading) return (loading ?? orElse)();
    if (this is _Success) return (success ?? orElse)((this as _Success).results);
    return (error ?? orElse)((this as _Error).message);
  }
}

class _Initial extends SearchState {
  const _Initial() : super._();
}

class _Loading extends SearchState {
  const _Loading() : super._();
}

class _Success extends SearchState {
  const _Success(this.results) : super._();
  @override
  final List<Listing> results;
}

class _Error extends SearchState {
  const _Error(this.message) : super._();
  @override
  final String message;
}
