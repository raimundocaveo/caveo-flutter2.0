import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import '../../../../core/domain/entities/user_profile.dart';
import '../../../payer/ui/data/models/payer_api_model.dart';
import '../../../payer/ui/data/repository/get_payer_repository.dart';
import '../../data/repository/get_natural_person_payer_repository.dart';
import '../model/natural_person_payer_item.dart';

class PersonalPayerViewModel extends ChangeNotifier {
  final GetNaturalPersonPayerRepository _getPersonalPayerRepository;
  final GetPayerRepository _getPayerRepository;
  late final getPersonalPayerListCommand = Command1(_getPersonalPayerList);
  late final getNaturalPersonPayerCommand = Command1(_getNaturalPersonPayer);

  final UserProfile userProfile;
  PayerAPIModel? _payerAPIModel;

  PayerAPIModel? get payerAPIModel => _payerAPIModel;

  NaturalPersonPayerItem? mostRecentInvoice;
  List<NaturalPersonPayerItem> invoiceList = [];
  final PagingController<int, NaturalPersonPayerItem> pagingController =
      PagingController(firstPageKey: 1);

  PersonalPayerViewModel({
    required GetNaturalPersonPayerRepository getPersonalPayerRepository,
    required GetPayerRepository getPayerRepository,
    required this.userProfile,
  })  : _getPersonalPayerRepository = getPersonalPayerRepository,
        _getPayerRepository = getPayerRepository {
    pagingController.addPageRequestListener((pageKey) async {
      try {
        final result = await _getPersonalPayerList(pageKey);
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

  AsyncResult<Unit> _getPersonalPayerList(int page) async {
    final enterpriseId = userProfile.enterprises.first.documentNumber;

    if (enterpriseId == null) {
      return Failure(Exception('Document number is empty'));
    }

    final response = await _getPersonalPayerRepository.getPersonalPayers(
      GetNaturalPersonPayerRepositoryInput(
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

  AsyncResult<Unit> _getNaturalPersonPayer(
    GetPayerRepositoryInput input,
  ) async {
    final response = await _getPayerRepository.getPayer(input);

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
