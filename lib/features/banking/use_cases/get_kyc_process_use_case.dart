import 'dart:async';

import '../../../api/routes/banking_routes.dart';
import '../models/kyc_process_status.dart';
  
class KycProcessResponse {
  final KycProcessStatus status;

  KycProcessResponse({required this.status});

  factory KycProcessResponse.fromJson(Map<String, dynamic> json) {
    return KycProcessResponse(status: KycProcessStatusExtension.fromString(json['status'] as String));
  }

  Map<String, dynamic> toJson() {
    return {'status': status.name};
  }
}

abstract class GetKycProcesStatusUseCaseProtocol {
  Future<dynamic> execute({required String id});
}

class GetKycProcesStatusUseCase extends GetKycProcesStatusUseCaseProtocol {
  final BankingRoutesProtocol routes;

  GetKycProcesStatusUseCase({required this.routes});

  @override
  Future<KycProcessResponse> execute({required String id}) async {
    final response = await routes.getKycProcessStatus(id: id);
    return KycProcessResponse.fromJson(response);
  }
}
