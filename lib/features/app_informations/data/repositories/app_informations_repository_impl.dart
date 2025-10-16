import 'package:flutter/material.dart';
import 'package:result_dart/result_dart.dart';
import '../../../../shared/services/v2/async_result_client.dart';
import '../model/required_version_response.dart';
import 'app_informations_repository.dart';

class AppInformationsRepositoryImpl implements AppInformationsRepository {
  final AsyncResultClient client;

  AppInformationsRepositoryImpl({required this.client});

  @override
  AsyncResult<RequiredVersionResponse> getRequiredVersion() async {
    final response = await client.get('/v3/force-update');

    final data = response.getOrNull();
    if (response.isError() || data == null) {
      return Failure(Exception('Failed to fetch data'));
    }

    final requiredVersionResponse = RequiredVersionResponse.fromJson(data.data);

    return Success(requiredVersionResponse);
  }
}
