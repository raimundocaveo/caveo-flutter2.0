import 'dart:async';

import 'package:dio/dio.dart';

import '../../../api/routes/banking_routes.dart';
import '../models/pix_claim_status.dart';

abstract class GetPixClaimStatusUseCaseUseCaseProtocol {
  Future<PixClaimStatusEnum> execute();
}

class GetPixClaimStatusUseCaseUseCase extends GetPixClaimStatusUseCaseUseCaseProtocol {
  final BankingRoutesProtocol routes;

  GetPixClaimStatusUseCaseUseCase({required this.routes});

  @override
  Future<PixClaimStatusEnum> execute() async {
    final response = await routes.getPixClaimStatus();

    if(response is DioException && response.response?.statusMessage == 'Account not found') {
      return PixClaimStatusEnum.not_initialized;
    }

    return PixClaimStatusExtension.fromString(response['status']);
  }
}
