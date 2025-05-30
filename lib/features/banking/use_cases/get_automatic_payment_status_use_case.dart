import '../../../api/routes/banking_routes.dart';

class AutomaticPaymentResponse {
  final String id;
  final bool automaticPayment;
  final String accountId;
  final DateTime createdAt;
  final DateTime updatedAt;

  AutomaticPaymentResponse({
    required this.id,
    required this.automaticPayment,
    required this.accountId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory AutomaticPaymentResponse.fromMap(Map<String, dynamic> map) {
    return AutomaticPaymentResponse(
      id: map['id'] as String,
      automaticPayment: map['automatic_payment'] as bool,
      accountId: map['account_id'] as String,
      createdAt: DateTime.parse(map['created_at'] as String),
      updatedAt: DateTime.parse(map['updated_at'] as String),
    );
  }
}

abstract class GetAutomaticPaymentStatusUseCaseProtocol {
  Future<AutomaticPaymentResponse> execute();
}

class GetAutomaticPaymentStatusUseCase
    extends GetAutomaticPaymentStatusUseCaseProtocol {
  final BankingRoutesProtocol routes;

  GetAutomaticPaymentStatusUseCase({required this.routes});

  @override
  Future<AutomaticPaymentResponse> execute() async {
    final response = await routes.getAutomaticPaymentStatus();
    return AutomaticPaymentResponse.fromMap(response);
  }
}
