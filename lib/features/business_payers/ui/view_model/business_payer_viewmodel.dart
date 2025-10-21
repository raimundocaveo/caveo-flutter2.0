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
  late final PagingController<int, BusinessPayerItem> pagingController;

  BusinessPayerViewModel({
    required GetBusinessPayerRepository getBusinessPayerRepository,
    required this.userProfile,
  }) : _getBusinessPayerRepository = getBusinessPayerRepository {
    pagingController = PagingController<int, BusinessPayerItem>(
      getNextPageKey: (state) =>
          state.lastPageIsEmpty ? null : state.nextIntPageKey,
      fetchPage: (pageKey) => _fetchPage(pageKey),
    );
  }

  @override
  void dispose() {
    pagingController.dispose();
    super.dispose();
  }

  Future<List<BusinessPayerItem>> _fetchPage(int pageKey) async {
    final enterpriseId = userProfile.enterprises.first.documentNumber;

    if (enterpriseId == null) {
      throw Exception('Document number is empty');
    }

    final response = await _getBusinessPayerRepository.getBusinessPayers(
      GetBusinessPayerRepositoryInput(
        enterpriseId: enterpriseId,
        page: pageKey,
        pageSize: 20,
      ),
    );

    return response.fold(
      (payers) {
        notifyListeners();
        return payers;
      },
      (error) {
        notifyListeners();
        throw error;
      },
    );
  }

  AsyncResult<Unit> _getBusinessPayerList(int page) async {
    try {
      await _fetchPage(page);
      return const Success(unit);
    } on Exception catch (error) {
      return Failure(error);
    } on Object catch (error) {
      return Failure(Exception(error.toString()));
    }
  }
}
