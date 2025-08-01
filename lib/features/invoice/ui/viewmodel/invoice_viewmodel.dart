import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../../data/repository/get_invoice_list_repository.dart';
import '../../data/repository/get_most_recent_issue_invoice_repository.dart';
import '../model/invoice_list_item.dart';

class InvoiceViewModel extends ChangeNotifier {
  final GetMostRecentIssueInvoiceRepository _mostRecentIssueInvoiceUseCase;
  final GetInvoiceListRepository _getInvoiceListUseCase;
  late final getMostRecentCommand = Command0(_getMostRecentInvoices);

  InvoiceListItem? mostRecentInvoice;
  List<InvoiceListItem> invoiceList = [];
  final PagingController<int, InvoiceListItem> pagingController =
      PagingController(firstPageKey: 1);

  InvoiceViewModel({
    required GetMostRecentIssueInvoiceRepository mostRecentIssueInvoiceUseCase,
    required GetInvoiceListRepository getInvoiceListUseCase,
  })  : _getInvoiceListUseCase = getInvoiceListUseCase,
        _mostRecentIssueInvoiceUseCase = mostRecentIssueInvoiceUseCase {
    pagingController.addPageRequestListener((pageKey) async {
      debugPrint('Requesting page: $pageKey');
      await _getInvoiceList(pageKey);
    });
  }

  @override
  void dispose() {
    pagingController.dispose();
    super.dispose();
  }

  AsyncResult<Unit> _getInvoiceList(int page) async {
    final response =
        await _getInvoiceListUseCase.execute(page: page, pageSize: 20);

    return response.fold(
      (invoices) {
        final isLastPage = invoices.length < 20;
        if (isLastPage) {
          pagingController.appendLastPage(invoices);
        } else {
          final nextPageKey = page + 1;
          pagingController.appendPage(invoices, nextPageKey);
        }

        notifyListeners();
        return const Success(unit);
      },
      (error) {
        notifyListeners();
        return Failure(error);
      },
    );
  }

  AsyncResult<InvoiceListItem> _getMostRecentInvoices() async {
    await Future.delayed(const Duration(seconds: 3));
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
