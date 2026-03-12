import 'package:flutter/foundation.dart';

/// Base app failure – map API/network errors to user-facing messages.
@immutable
abstract class AppFailure {
  const AppFailure(this.message);
  final String message;
}

class ServerFailure extends AppFailure {
  const ServerFailure(super.message);
}

class NetworkFailure extends AppFailure {
  const NetworkFailure([String message = 'No internet connection']) : super(message);
}

class AuthFailure extends AppFailure {
  const AuthFailure(super.message);
}

class ValidationFailure extends AppFailure {
  const ValidationFailure(super.message);
}

class UnknownFailure extends AppFailure {
  const UnknownFailure([String message = 'Something went wrong']) : super(message);
}
