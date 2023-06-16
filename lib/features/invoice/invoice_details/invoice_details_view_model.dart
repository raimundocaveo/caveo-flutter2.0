import 'dart:ui';

import 'package:flutter/src/widgets/icon_data.dart';
import 'package:flutter/src/widgets/scroll_controller.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../shared/models/fatura_model.dart';
import '../../../support/extensions/date_time_formatter.dart';
import '../../../support/extensions/double_formatter.dart';
import '../../../support/utils/constants.dart';
import '../components/invoice_expanded_item/invoice_expanded_item_view.dart';
import '../components/invoice_expanded_item/invoice_expanded_item_view_model.dart';
import '../models/expanded_item.dart';
import '../use_cases/create_invoice_use_case.dart';
import 'invoice_details_view_controller.dart';

class InvoiceDetailsViewModel extends InvoiceDetailsProtocol {
  double _opacity = 1.0;
  bool _isLoadingButton = false;

  final Fatura invoice;
  final Localization l10n;
  final ScrollController _scrollController;
  final CreateInvoiceUseCaseProtocol createInvoiceUseCase;

  InvoiceDetailsViewModel({
    required scrollController,
    required this.l10n,
    required this.invoice,
    required this.createInvoiceUseCase,
  }) : _scrollController = scrollController;

  @override
  String get iconPathStatus => '';

  @override
  String get invoiceMessage => invoice.style.statusLabel ?? '';

  @override
  String get invoiceStatus => invoice.statusLabel;

  @override
  IconData get iconData => invoice.style.icon;

  @override
  Color get iconColor => invoice.style.color;

  @override
  String get clientName => invoice.client?.name ?? '';

  @override
  double get opacity => _opacity;

  @override
  ScrollController get scrollController => _scrollController;

  @override
  String get invoiceDescription => invoice.observation ?? '';

  @override
  bool get isLoadingButton => _isLoadingButton;

  @override
  bool get hasBilling => invoice.statusEnum == FaturaStatus.FATURADO;

  @override
  bool get hasSolicitation => invoice.statusEnum == FaturaStatus.FATURAMENTO_SOLICITADO;

  @override
  String get billingDate {
    final billingDate = invoice.expectedDate ?? '';

    return billingDate.toDate().toFormattedString(DateFormatType.shortDisplay);
  }

  @override
  String get invoiceAmount {
    final amount = invoice.total ?? 0.0;

    return amount.toMoney();
  }

  @override
  String get issueDate {
    final issueData = invoice.issueDate ?? '';

    return issueData.toDate().toFormattedString(DateFormatType.shortDisplay);
  }

  @override
  void didTapCreateInvoice() {
    onTapCreateInvoice?.call();
  }

  @override
  void didTapCancelInvoice() {
    onTapCancelInvoice?.call();
    // TODO: implement didTapCancelInvoice
  }

  @override
  void didTapDuplicateInvoice() {
    // TODO: implement didTapDuplicateInvoice
  }

  @override
  void createInvoice() {
    _changeLoadingButton(true);
    createInvoiceUseCase.execute(
      invoice: invoice,
      success: (invoice) {
        print('criuou fatura');
        _changeLoadingButton(false);

        onSuccessCreateInvoice?.call();
      },
      failure: (error) {
        print('erro ao criar fatura');
      },
    );
  }

  @override
  InvoiceExpandedItemViewModelProtocol get financeContactsViewModel {
    return InvoiceExpandedItemViewModel(
      titleItem: 'Contato financeiro',
      items: _financialEmail,
      iconPathItem: Constants.icPersonPath,
    );
  }

  @override
  InvoiceExpandedItemViewModelProtocol get selectedServicesViewModel {
    return InvoiceExpandedItemViewModel(
      titleItem: 'Serviços selecionados',
      items: _selectedServices,
      iconPathItem: Constants.icPaymentPath,
    );
  }

  @override
  void addScrollListener() {
    _scrollController.addListener(_onScroll);
  }

  @override
  void disposeListener() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
  }

  void _onScroll() {
    _opacity = 1.0 - _scrollController.offset / 25;
    _opacity = _opacity.clamp(0.0, 1.0);
    notifyListeners();
  }

  List<ExpandedItem> get _selectedServices {
    final services = invoice.servicos ?? [];

    return services.map((service) {
      final serviceDate = service.data ?? '';

      return ExpandedItem(
        title: service.observacoes ?? '',
        subtitle: serviceDate.toDate().toFormattedString(DateFormatType.shortDisplay),
      );
    }).toList();
  }

  List<ExpandedItem> get _financialEmail {
    final email = invoice.client?.financialEmail;

    return [ExpandedItem(title: email ?? '')];
  }

  void _changeLoadingButton(bool isLoading) {
    _isLoadingButton = isLoading;
    notifyListeners();
  }
}
