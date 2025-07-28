import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import '../../data/usecase/get_most_recent_issue_invoice.dart';
import '../../domain/entities/invoice.dart';

class InvoiceViewModel extends ChangeNotifier {
  final GetMostRecentIssueInvoiceUseCase _mostRecentIssueInvoiceUseCase;
  late final getMostRecentCommand = Command0(_getMostRecentInvoices);
  InvoiceEntity? mostRecentInvoice;

  InvoiceViewModel({
    required GetMostRecentIssueInvoiceUseCase mostRecentIssueInvoiceUseCase,
  }) : _mostRecentIssueInvoiceUseCase = mostRecentIssueInvoiceUseCase;

  AsyncResult<InvoiceEntity> _getMostRecentInvoices() async {
    final response = await _mostRecentIssueInvoiceUseCase.execute('');

    return response.fold(
      (invoice) {
        mostRecentInvoice = invoice;
        notifyListeners();
        return Success(invoice);
      },
      (error) {
        notifyListeners();
        return Failure(error);
      },
    );
  }
}
