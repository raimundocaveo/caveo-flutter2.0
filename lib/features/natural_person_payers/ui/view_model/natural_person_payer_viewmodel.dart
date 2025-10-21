import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import '../../../../core/domain/entities/user_profile.dart';

import '../../data/repository/get_natural_person_payer_repository.dart';
import '../model/natural_person_payer_item.dart';

class PersonalPayerViewModel extends ChangeNotifier {
  final GetNaturalPersonPayerRepository _getPersonalPayerRepository;
  late final getPersonalPayerListCommand = Command1(_getPersonalPayerList);
  final UserProfile userProfile;

  NaturalPersonPayerItem? mostRecentInvoice;
  List<NaturalPersonPayerItem> invoiceList = [];
  late final PagingController<int, NaturalPersonPayerItem> pagingController;

  PersonalPayerViewModel({
    required GetNaturalPersonPayerRepository getPersonalPayerRepository,
    required this.userProfile,
  }) : _getPersonalPayerRepository = getPersonalPayerRepository {
    pagingController = PagingController<int, NaturalPersonPayerItem>(
      getNextPageKey: (state) => state.lastPageIsEmpty ? null : state.nextIntPageKey,
      fetchPage: (pageKey) => _fetchPage(pageKey),
    );
  }

  @override
  void dispose() {
    pagingController.dispose();
    super.dispose();
  }

  Future<List<NaturalPersonPayerItem>> _fetchPage(int pageKey) async {
    final enterpriseId = userProfile.enterprises.first.documentNumber;

    if (enterpriseId == null) {
      throw Exception('Document number is empty');
    }

    final response = await _getPersonalPayerRepository.getPersonalPayers(
      GetNaturalPersonPayerRepositoryInput(
        enterpriseId: enterpriseId,
        page: pageKey,
        pageSize: 20, // Adjust page size as needed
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

  AsyncResult<Unit> _getPersonalPayerList(int page) async {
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
