import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import '../../data/repository/get_business_payer_repository.dart';
import '../model/business_payer_item.dart';

class BusinessPayerViewModel extends ChangeNotifier {
  final GetBusinessPayerRepository _getBusinessPayerRepository;
  late final getBusinessPayerListCommand = Command1(_getBusinessPayerList);

  BusinessPayerItem? mostRecentInvoice;
  List<BusinessPayerItem> invoiceList = [];
  final PagingController<int, BusinessPayerItem> pagingController =
      PagingController(firstPageKey: 1);

  BusinessPayerViewModel(
      {required GetBusinessPayerRepository getBusinessPayerRepository})
      : _getBusinessPayerRepository = getBusinessPayerRepository {
    pagingController.addPageRequestListener((pageKey) async {
      await _getBusinessPayerList(pageKey);
    });
  }

  @override
  void dispose() {
    pagingController.dispose();
    super.dispose();
  }

  AsyncResult<Unit> _getBusinessPayerList(int page) async {
    final response = await _getBusinessPayerRepository.getBusinessPayers(
      GetBusinessPayerRepositoryInput(
        enterpriseId: 'your_enterprise_id', // Replace with actual enterprise ID
        page: page,
        pageSize: 20, // Adjust page size as needed
      ),
    );

    return response.fold(
      (payers) {
        final isLastPage = payers.length < 20;
        if (isLastPage) {
          pagingController.appendLastPage(payers);
        } else {
          final nextPageKey = page + 1;
          pagingController.appendPage(payers, nextPageKey);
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
}
