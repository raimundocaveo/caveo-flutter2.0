import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import '../../data/usecase/get_invoice_list.dart';
import '../../data/usecase/get_most_recent_issue_invoice.dart';
import '../../domain/entities/invoice.dart';

class InvoiceViewModel extends ChangeNotifier {
  final GetMostRecentIssueInvoiceUseCase _mostRecentIssueInvoiceUseCase;
  final GetInvoiceList _getInvoiceListUseCase;
  late final getMostRecentCommand = Command0(_getMostRecentInvoices);
  late final getInvoiceListCommand = Command0(_getInvoiceList);
  InvoiceEntity? mostRecentInvoice;
  List<InvoiceEntity> invoiceList = [];

  InvoiceViewModel({
    required GetMostRecentIssueInvoiceUseCase mostRecentIssueInvoiceUseCase,
    required GetInvoiceList getInvoiceListUseCase,
  })  : _getInvoiceListUseCase = getInvoiceListUseCase,
        _mostRecentIssueInvoiceUseCase = mostRecentIssueInvoiceUseCase;

  AsyncResult<List<InvoiceEntity>> _getInvoiceList() async {
    final response =
        await _getInvoiceListUseCase.execute(page: 1, pageSize: 20);

    return response.fold(
      (invoices) {
        invoiceList = invoices;
        notifyListeners();
        return Success(invoices);
      },
      (error) {
        notifyListeners();
        return Failure(error);
      },
    );
  }

  AsyncResult<InvoiceEntity> _getMostRecentInvoices() async {
    // final response = await _mostRecentIssueInvoiceUseCase.execute('');

    // return response.fold(
    //   (invoice) {
    //     mostRecentInvoice = invoice;
    //     notifyListeners();
    //     return Success(invoice);
    //   },
    //   (error) {
    //     notifyListeners();
    //     return Failure(error);
    //   },
    // );

    return Success(InvoiceEntity.create(
      id: 'id',
      enterpriseId: 'enterpriseId',
      amount: 0,
      description: 'description',
      issueDate: '',
      status: 'status',
    ));
  }
}
