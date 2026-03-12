// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

part of 'user_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

abstract class _$UserModel {
  const _$UserModel();

  String get id;
  String get email;
  String? get displayName;
  String? get avatarUrl;
}

class _UserModel extends UserModel {
  const _UserModel({
    required this.id,
    required this.email,
    this.displayName,
    this.avatarUrl,
  }) : super._();

  @override
  final String id;
  @override
  final String email;
  @override
  final String? displayName;
  @override
  final String? avatarUrl;
}
