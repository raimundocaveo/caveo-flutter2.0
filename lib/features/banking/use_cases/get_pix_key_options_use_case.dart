import 'dart:async';
import '../../../api/routes/banking_routes.dart';

class PixKeyOptionsResponse {
  final String? cpf;
  final String? email;
  final String? phone;

  PixKeyOptionsResponse({
    this.cpf,
    this.email,
    this.phone,
  });

  factory PixKeyOptionsResponse.fromJson(Map<String, dynamic> json) {
    return PixKeyOptionsResponse(
      cpf: json['cpf'],
      email: json['email'],
      phone: json['phone'],
    );
  }
}

abstract class GetPixKeyOptionsUseCaseProtocol {
  Future<PixKeyOptionsResponse> execute();
}

class GetPixKeyOptionsUseCase extends GetPixKeyOptionsUseCaseProtocol {
  final BankingRoutesProtocol routes;

  GetPixKeyOptionsUseCase({required this.routes});

  @override
  Future<PixKeyOptionsResponse> execute() async {
    final response = await routes.getPixKeyOptions();
    return PixKeyOptionsResponse.fromJson(response);
  }
}
