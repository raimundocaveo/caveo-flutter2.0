import '../../../api/routes/banking_routes.dart';

class SetAutomaticPaymentResponse {
  final String id;
  final bool automaticPayment;
  final String accountId;
  final DateTime updatedAt;

  SetAutomaticPaymentResponse({
    required this.id,
    required this.automaticPayment,
    required this.accountId,
    required this.updatedAt,
  });

  factory SetAutomaticPaymentResponse.fromMap(Map<String, dynamic> map) {
    return SetAutomaticPaymentResponse(
      id: map['id'] as String,
      automaticPayment: map['automatic_payment'] as bool? ?? false,
      accountId: map['account_id'] as String,
      updatedAt: DateTime.parse(map['updated_at'] as String? ?? ''),
    );
  }
}

abstract class SetAutomaticPaymentStatusUseCaseProtocol {
  Future<SetAutomaticPaymentResponse> execute(bool automaticPayment);
}

class SetAutomaticPaymentStatusUseCase
    extends SetAutomaticPaymentStatusUseCaseProtocol {
  final BankingRoutesProtocol routes;

  SetAutomaticPaymentStatusUseCase({required this.routes});

  @override
  Future<SetAutomaticPaymentResponse> execute(bool automaticPayment) async {
    final response = await routes.setAutomaticPaymentStatus(
        automaticPayment: automaticPayment);
    return SetAutomaticPaymentResponse.fromMap(response);
  }
}
