import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import '../../../../core/domain/entities/user_profile.dart';
import '../../../Personal_payers/ui/model/Personal_payer_item.dart';
import '../../data/repository/get_personal_payer_repository.dart';

class PersonalPayerViewModel extends ChangeNotifier {
  final GetPersonalPayerRepository _getPersonalPayerRepository;
  late final getPersonalPayerListCommand = Command1(_getPersonalPayerList);
  final UserProfile userProfile;

  PersonalPayerItem? mostRecentInvoice;
  List<PersonalPayerItem> invoiceList = [];
  final PagingController<int, PersonalPayerItem> pagingController =
      PagingController(firstPageKey: 1);

  PersonalPayerViewModel({
    required GetPersonalPayerRepository getPersonalPayerRepository,
    required this.userProfile,
  }) : _getPersonalPayerRepository = getPersonalPayerRepository {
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
      GetPersonalPayerRepositoryInput(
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
