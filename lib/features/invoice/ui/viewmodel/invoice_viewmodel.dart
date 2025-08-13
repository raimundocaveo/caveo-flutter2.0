import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import '../../../../core/domain/entities/user_profile.dart';
import '../../../../design-system/tokens.dart';
import '../../../../support/extensions/string_formatter.dart';
import '../../../business_payers/domain/business_payer_entity.dart';
import '../../data/repository/create_invoice_repository.dart';
import '../../data/repository/get_invoice_list_repository.dart';
import '../../data/repository/get_most_recent_issue_invoice_repository.dart';
import '../../domain/entities/invoice.dart';
import '../../domain/entities/payer.dart';
import '../../domain/value-object/invoice_amout.dart';
import '../../domain/value-object/invoice_description.dart';
import '../../domain/value-object/invoice_issue_date.dart';
import '../../domain/value-object/invoice_status.dart';
import '../model/invoice_list_item.dart';

class InvoiceViewModel extends ChangeNotifier {
  final GetMostRecentIssueInvoiceRepository _mostRecentIssueInvoiceRepository;
  final CreateInvoiceRepository _createInvoiceRepository;
  final GetInvoiceListRepository _getInvoiceListUseCase;
  late final getMostRecentCommand = Command0(_getMostRecentInvoices);
  late final createInvoiceCommand = Command0(_createInvoice);

  late final UserProfile _userProfile;
  InvoiceListItem? _mostRecentInvoice;
  InvoiceEntity _invoice;

  InvoiceEntity get invoice => _invoice;
  InvoiceListItem? get mostRecentInvoice => _mostRecentInvoice;

  void resetInvoice() {
    _invoice = InvoiceEntity.empty();
    notifyListeners();
  }

  void updateAmount(String newAmount) {
    try {
      final amount = InvoiceAmountValueObject.create(newAmount.moneyToDouble());
      _invoice = _invoice.copyWith(amount: amount);
    } on ArgumentError {
      _invoice = _invoice.copyWith(amount: InvoiceAmountValueObject.empty());
    }
    notifyListeners();
  }

  void updateDescription(String newDescription) {
    try {
      _invoice = _invoice.copyWith(
          description: InvoiceDescriptionValueObject.create(newDescription));
    } on ArgumentError {
      _invoice =
          _invoice.copyWith(description: InvoiceDescriptionValueObject.empty());
    }
    notifyListeners();
  }

  void updatePayer(PayerEntity payer) {
    _invoice = _invoice.copyWith(payer: payer);
    notifyListeners();
  }

  void updateIssueDate(DateTime newIssueDate) {
    try {
      _invoice = _invoice.copyWith(
          expectedDate: InvoiceExpectedDateValueObject.create(newIssueDate));
    } on ArgumentError {
      _invoice = _invoice.copyWith(
          expectedDate: InvoiceExpectedDateValueObject.empty());
    }

    notifyListeners();
  }

  final PagingController<int, InvoiceListItem> pagingController =
      PagingController(firstPageKey: 1);

  InvoiceViewModel({
    required GetMostRecentIssueInvoiceRepository mostRecentIssueInvoiceUseCase,
    required GetInvoiceListRepository getInvoiceListUseCase,
    required InvoiceEntity invoice,
    required CreateInvoiceRepository createInvoiceRepository,
    required UserProfile userProfile,
  })  : _getInvoiceListUseCase = getInvoiceListUseCase,
        _mostRecentIssueInvoiceRepository = mostRecentIssueInvoiceUseCase,
        _invoice = invoice,
        _createInvoiceRepository = createInvoiceRepository,
        _userProfile = userProfile {
    pagingController.addPageRequestListener((pageKey) async {
      await _getInvoiceList(pageKey);
    });
  }

  @override
  void dispose() {
    pagingController.dispose();
    super.dispose();
  }

  Map<String, Color> _titleColor() {
    return {
      InvoiceStatusValueObject.toEmit().status: Tokens.colors.brand.s700,
      InvoiceStatusValueObject.canceled().status: Tokens.colors.error.s800,
      InvoiceStatusValueObject.cancelFailed().status: Tokens.colors.error.s800,
      InvoiceStatusValueObject.emitted().status: Tokens.colors.brandGreen.s600,
    };
  }

  Map<String, Color> _iconColor() {
    return {
      InvoiceStatusValueObject.toEmit().status: Tokens.colors.brand.s700,
      InvoiceStatusValueObject.canceled().status: Tokens.colors.error.s800,
      InvoiceStatusValueObject.cancelFailed().status: Tokens.colors.error.s800,
      InvoiceStatusValueObject.emitted().status: Tokens.colors.brandGreen.s700,
    };
  }

  Map<String, Color> _backgroundColor() {
    return {
      InvoiceStatusValueObject.toEmit().status: Tokens.colors.brand.s50,
      InvoiceStatusValueObject.canceled().status: Tokens.colors.error.s50,
      InvoiceStatusValueObject.cancelFailed().status: Tokens.colors.error.s50,
      InvoiceStatusValueObject.emitted().status: Tokens.colors.brandGreen.s50,
    };
  }

  Color getTitleColor(InvoiceStatusValueObject status) {
    return _titleColor()[status.status] ?? Tokens.colors.brand.s700;
  }

  Color getIconColor(InvoiceStatusValueObject status) {
    return _iconColor()[status.status] ?? Tokens.colors.brand.s700;
  }

  Color getBackgroundColor(InvoiceStatusValueObject status) {
    return _backgroundColor()[status.status] ?? Tokens.colors.brand.s50;
  }

  AsyncResult<Unit> _getInvoiceList(int page) async {
    final documentNumber = _userProfile.enterprises.first.documentNumber;
    if (documentNumber == null) {
      return Failure(Exception('CNPJ não encontrado'));
    }
    final response = await _getInvoiceListUseCase.execute(
      page: page,
      pageSize: 20,
      documentNumber: documentNumber,
    );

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

  AsyncResult<Unit> _getMostRecentInvoices() async {
    final documentNumber = _userProfile.enterprises.first.documentNumber;
    if (documentNumber == null) {
      return Failure(Exception('CNPJ não encontrado'));
    }
    final response =
        await _mostRecentIssueInvoiceRepository.execute(documentNumber);

    return response.fold(
      (invoice) {
        _mostRecentInvoice = invoice;
        notifyListeners();
        return const Success(unit);
      },
      (error) {
        notifyListeners();
        return Failure(error);
      },
    );
  }

  AsyncResult<Unit> _createInvoice() async {
    final documentNumber = _userProfile.enterprises.first.documentNumber;

    if (documentNumber == null) {
      return Failure(Exception('CNPJ não encontrado'));
    }

    final response = await _createInvoiceRepository.createInvoice(
      _userProfile,
      _invoice,
    );

    return response.fold(
      (success) {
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
