// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

part of 'auth_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

abstract class _$AuthState {
  const _$AuthState();

  AuthState get _value => this as AuthState;

  R when<R>({
    required R Function() unauthenticated,
    required R Function() loading,
    required R Function(User user) authenticated,
    required R Function(String message) error,
  }) {
    if (this is _Unauthenticated) return unauthenticated();
    if (this is _Loading) return loading();
    if (this is _Authenticated) return authenticated((this as _Authenticated).user);
    return error((this as _Error).message);
  }

  R maybeWhen<R>({
    R Function()? unauthenticated,
    R Function()? loading,
    R Function(User user)? authenticated,
    R Function(String message)? error,
    required R Function() orElse,
  }) {
    if (this is _Unauthenticated) return (unauthenticated ?? orElse)();
    if (this is _Loading) return (loading ?? orElse)();
    if (this is _Authenticated) return (authenticated ?? orElse)((this as _Authenticated).user);
    return (error ?? orElse)((this as _Error).message);
  }
}

class _Unauthenticated extends AuthState {
  const _Unauthenticated() : super._();
}

class _Loading extends AuthState {
  const _Loading() : super._();
}

class _Authenticated extends AuthState {
  const _Authenticated(this.user) : super._();
  @override
  final User user;
}

class _Error extends AuthState {
  const _Error(this.message) : super._();
  @override
  final String message;
}
