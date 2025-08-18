import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import '../../../../core/domain/entities/user_profile.dart';
import '../../../../support/extensions/string_formatter.dart';
import '../../data/repository/create_invoice_repository.dart';
import '../../domain/entities/invoice.dart';
import '../../domain/entities/payer.dart';
import '../../domain/value-object/invoice_amout.dart';
import '../../domain/value-object/invoice_description.dart';
import '../../domain/value-object/invoice_issue_date.dart';

class InvoiceFormViewModel extends ChangeNotifier {
  final CreateInvoiceRepository _createInvoiceRepository;
  late final createInvoiceCommand = Command0(_createInvoice);
  late final UserProfile _userProfile;
  InvoiceEntity _invoice;

  InvoiceEntity get invoice => _invoice;

  InvoiceFormViewModel({
    required InvoiceEntity invoice,
    required CreateInvoiceRepository createInvoiceRepository,
    required UserProfile userProfile,
  })  : _invoice = invoice,
        _createInvoiceRepository = createInvoiceRepository,
        _userProfile = userProfile;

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
