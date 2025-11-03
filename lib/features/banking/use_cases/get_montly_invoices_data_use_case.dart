import 'dart:async';

import '../../../api/routes/banking_routes.dart';
import '../models/invoice_data.dart';

abstract class GetMontlyInvoicesDatayUseCaseProtocol {
  FutureOr<InvoiceData> execute();
}

class GetMontlyInvoicesDatayUseCase extends GetMontlyInvoicesDatayUseCaseProtocol {
  final BankingRoutesProtocol routes;

  GetMontlyInvoicesDatayUseCase({required this.routes});

  @override
  FutureOr<InvoiceData> execute() async {  
    final jsonData = await routes.getMontlyInvoicesData();

    return InvoiceData.fromJson(jsonData);
  }
}
