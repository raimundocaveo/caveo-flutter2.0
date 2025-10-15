import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import '../../../../core/domain/entities/user_profile.dart';
import '../../../payer/ui/data/models/payer_api_model.dart';
import '../../../payer/ui/data/repository/delete_payer_repository.dart';
import '../../../payer/ui/data/repository/get_business_payer_repository.dart';
import '../../data/repository/get_business_payer_list_repository.dart';
import '../model/business_payer_item.dart';

class BusinessPayerViewModel extends ChangeNotifier {
  final GetBusinessPayerListRepository _getBusinessPayerRepository;
  final GetBusinessPayerRepository _getBusinessPayerDetailRepository;
  final DeletePayerRepository _deletePayerRepository;

  late final getBusinessPayerListCommand = Command1(_getBusinessPayerList);
  late final getBusinessPayerDetailCommand = Command1(_getBusinessPayerDetail);
  late final deletePayerCommand = Command1(_deletePayer);
  final UserProfile userProfile;
  PayerAPIModel? _payerAPIModel;

  PayerAPIModel? get payerAPIModel => _payerAPIModel;

  BusinessPayerItem? mostRecentInvoice;
  final PagingController<int, BusinessPayerItem> pagingController =
      PagingController(firstPageKey: 1);

  BusinessPayerViewModel({
    required GetBusinessPayerListRepository getBusinessPayerRepository,
    required GetBusinessPayerRepository getBusinessPayerDetailRepository,
    required DeletePayerRepository deletePayerRepository,
    required this.userProfile,
  })  : _getBusinessPayerRepository = getBusinessPayerRepository,
        _getBusinessPayerDetailRepository = getBusinessPayerDetailRepository,
        _deletePayerRepository = deletePayerRepository {
    pagingController.addPageRequestListener((pageKey) async {
      try {
        final result = await _getBusinessPayerList(pageKey);
        result.fold(
          (success) => null,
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
    final enterpriseId = userProfile.enterprises.first.documentNumber;

    if (enterpriseId == null) {
      return Failure(Exception('Document number is empty'));
    }

    final response = await _getBusinessPayerRepository.getBusinessPayers(
      GetBusinessPayerListRepositoryInput(
        enterpriseId: enterpriseId,
        page: page,
        pageSize: 20,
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

  AsyncResult<Unit> _deletePayer(String payerId) async {
    final response = await _deletePayerRepository.deletePayer(payerId);

    return response.fold(
      (success) {
        pagingController.refresh();
        notifyListeners();
        return const Success(unit);
      },
      (error) {
        notifyListeners();
        return Failure(error);
      },
    );
  }

  AsyncResult<Unit> _getBusinessPayerDetail(String payerId) async {
    final response = await _getBusinessPayerDetailRepository.getBusinessPayer(
      GetBusinessPayerRepositoryInput(
        payerId: payerId,
      ),
    );

    return response.fold(
      (payer) {
        _payerAPIModel = payer;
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
