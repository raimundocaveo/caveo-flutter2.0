import 'dart:convert';

import 'package:result_dart/result_dart.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../shared/models/myself_model.dart';
import '../../../shared/services/storage_service.dart';

import '../../../support/utils/storage_keys.dart';
import 'user_storage.dart';

class UserStorageImpl implements UserStorage {
  final StorageService _storageService;

  UserStorageImpl(this._storageService);

  @override
  AsyncResult<Myself> getMySelfData() async {
    try {
      final result =
          await _storageService.getSecureValue(key: StorageKeys.myself);
      if (result == null) {
        return Failure(Exception('User not found'));
      }
      final user = Myself.fromJson(jsonDecode(result));
      return Success(user);
    } on Exception catch (e, stackTrace) {
      await Sentry.captureException(e, stackTrace: stackTrace);
      return Failure(Exception('Error getting user'));
    }
  }

  @override
  AsyncResult<Unit> saveMySelfData(Myself user) async {
    try {
      await _storageService.setSecureValue(
          key: StorageKeys.myself, value: json.encode(user));
      return const Success(unit);
    } on Exception catch (e, stackTrace) {
      await Sentry.captureException(e, stackTrace: stackTrace);
      return Failure(Exception('Error saving user'));
    }
  }
}
