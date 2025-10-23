import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import '../../../../core/domain/entities/user_profile.dart';
import '../../../../support/extensions/string_formatter.dart';
import '../../data/repository/create_invoice_repository.dart';
import '../../data/repository/get_allowed_cities_repository.dart';
import '../../data/repository/update_invoice_repository.dart';
import '../../domain/entities/invoice.dart';
import '../../domain/entities/payer.dart';
import '../../domain/entities/service_city.dart';
import '../../domain/value-object/invoice_amout.dart';
import '../../domain/value-object/invoice_description.dart';
import '../../domain/value-object/invoice_issue_date.dart';
import '../model/invoice_detail.dart';

enum FormMode { create, edit, review, duplicate }

class InvoiceFormViewModel extends ChangeNotifier {
  final CreateInvoiceRepository _createInvoiceRepository;
  final UpdateInvoiceRepository _updateInvoiceRepository;
  late final createInvoiceCommand = Command0(_createInvoice);
  late final updateInvoiceCommand = Command0(_updateInvoice);
  late final UserProfile _userProfile;
  FormMode formMode = FormMode.create;

  InvoiceEntity _invoice;

  InvoiceEntity get invoice => _invoice;

  set update(InvoiceEntity value) {
    _invoice = value;
    notifyListeners();
  }

  InvoiceFormViewModel({
    required InvoiceEntity invoice,
    required CreateInvoiceRepository createInvoiceRepository,
    required UserProfile userProfile,
    required UpdateInvoiceRepository updateInvoiceRepository,
  })  : _invoice = invoice,
        _createInvoiceRepository = createInvoiceRepository,
        _userProfile = userProfile,
        _updateInvoiceRepository = updateInvoiceRepository;

  void resetInvoice() {
    _invoice = InvoiceEntity.empty(
      _userProfile,
    );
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

  DateTime handleInitialDate(InvoiceFormViewModel invoiceViewModel) {
    return invoiceViewModel.invoice.previewReceivedAt != null &&
            !invoiceViewModel.invoice.previewReceivedAt!
                .isBefore(invoiceViewModel.invoice.expectedDate.value)
        ? invoiceViewModel.invoice.previewReceivedAt!
        : invoiceViewModel.invoice.expectedDate.value;
  }

  void updateServiceCity(GetAllowedCitiesListOutput city) {
    _invoice = _invoice.copyWith(
      serviceCity: InvoiceServiceCityEntity(
        city: city.name,
        uf: city.uf,
      ),
    );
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
      invoice.updateExpectedDate(newIssueDate);
    } on ArgumentError {
      _invoice = _invoice.copyWith(
        expectedDate: InvoiceExpectedDateValueObject.empty(),
      );
    }

    notifyListeners();
  }

  void updateReceivedPreviewDate(DateTime newReceivedPreviewDate) {
    _invoice = _invoice.copyWith(previewReceivedAt: newReceivedPreviewDate);

    notifyListeners();
  }

  bool isSameDate(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  bool isTheSameInvoice(InvoiceDetail originalInvoice) {
    return _invoice.amount.value == originalInvoice.amount &&
        _invoice.description.description == originalInvoice.description &&
        _invoice.payer.documentNumber ==
            originalInvoice.serviceRecipient.documentNumber.document &&
        isSameDate(
          _invoice.expectedDate.value,
          originalInvoice.expectedDate!,
        );
  }

  AsyncResult<CreateInvoiceRepositoryOutput> _createInvoice() async {
    try {
      final documentNumber = _userProfile.enterprises.first.documentNumber;

      if (documentNumber == null) {
        return Failure(Exception('CNPJ não encontrado'));
      }

      final response = await _createInvoiceRepository.createInvoice(
        _userProfile,
        _invoice,
      );
      notifyListeners();
      return response;
    } on Object {
      return Failure(Exception('Erro ao criar a nota fiscal'));
    }
  }

  AsyncResult<Unit> _updateInvoice() async {
    final documentNumber = _userProfile.enterprises.first.documentNumber;

    if (documentNumber == null) {
      return Failure(Exception('CNPJ não encontrado'));
    }

    final response = await _updateInvoiceRepository.updateInvoice(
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
