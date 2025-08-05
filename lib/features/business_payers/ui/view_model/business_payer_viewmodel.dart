import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import '../../../../core/domain/entities/user_profile.dart';
import '../../data/repository/get_business_payer_repository.dart';
import '../model/business_payer_item.dart';

class BusinessPayerViewModel extends ChangeNotifier {
  final GetBusinessPayerRepository _getBusinessPayerRepository;
  late final getBusinessPayerListCommand = Command1(_getBusinessPayerList);
  final UserProfile userProfile;

  BusinessPayerItem? mostRecentInvoice;
  List<BusinessPayerItem> invoiceList = [];
  final PagingController<int, BusinessPayerItem> pagingController =
      PagingController(firstPageKey: 1);

  BusinessPayerViewModel({
    required GetBusinessPayerRepository getBusinessPayerRepository,
    required this.userProfile,
  }) : _getBusinessPayerRepository = getBusinessPayerRepository {
    pagingController.addPageRequestListener((pageKey) async {
      try {
        final result = await _getBusinessPayerList(pageKey);
        result.fold(
          (success) => null, // Success is handled in the command
          (failure) {
            pagingController.error = failure;
            notifyListeners();
          },
        );
      } on Exception catch (e) {
        pagingController.error = e;
        notifyListeners();
      }
    });
  }

  @override
  void dispose() {
    pagingController.dispose();
    super.dispose();
  }

  AsyncResult<Unit> _getBusinessPayerList(int page) async {
    final enterpriseId = userProfile.enterprises.first.id;

    if (enterpriseId == null) {
      return Failure(Exception('Document number is empty'));
    }

    final response = await _getBusinessPayerRepository.getBusinessPayers(
      GetBusinessPayerRepositoryInput(
        enterpriseId: enterpriseId,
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
