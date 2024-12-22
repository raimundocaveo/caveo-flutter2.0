import 'dart:async';

import '../../../api/routes/banking_routes.dart';

class PixKeyResponse {
  final String? key;

  PixKeyResponse({this.key});

  factory PixKeyResponse.fromJson(Map<String, dynamic> json) {
    return PixKeyResponse(key: json['outgoing_pix_key']);
  }
}

abstract class GetPixKeyUseCaseProtocol {
  Future<PixKeyResponse> execute();
}

class GetPixKeyUseCase extends GetPixKeyUseCaseProtocol {
  final BankingRoutesProtocol routes;

  GetPixKeyUseCase({required this.routes});

  @override
  Future<PixKeyResponse> execute() async {
    final response = await routes.getPixKey();
    return PixKeyResponse.fromJson(response);
  }
}
