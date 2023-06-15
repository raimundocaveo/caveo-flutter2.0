import 'dart:ui';

import 'package:flutter/src/widgets/icon_data.dart';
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
  final Fatura invoice;
  final Localization l10n;
  final CreateInvoiceUseCaseProtocol createInvoiceUseCase;

  InvoiceDetailsViewModel({
    required this.l10n,
    required this.invoice,
    required this.createInvoiceUseCase,
  });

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
  String get billingDate {
    final billingDate = invoice.expectedDate ?? '';

    return billingDate.toDate().toFormattedString(DateFormatType.shortDisplay);
  }

  @override
  String get clientName => invoice.client?.name ?? '';

  @override
  String get invoiceAmount {
    final amount = invoice.total ?? 0.0;

    return amount.toMoney();
  }

  @override
  String get invoiceDescription => invoice.observation ?? '';

  @override
  String get issueDate {
    final issueData = invoice.issueDate ?? '';

    return issueData.toDate().toFormattedString(DateFormatType.shortDisplay);
  }

  @override
  void didTapCreateInvoice() {
    showDialog?.call();
  }

  @override
  void createInvoice() {
    createInvoiceUseCase.execute(
      invoice: invoice,
      success: (invoice) {
        print('criuou fatura');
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
      items: _nameSelectedServices,
      iconPathItem: Constants.icPaymentPath,
    );
  }

  List<ExpandedItem> get _nameSelectedServices {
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

  @override
  bool get hasBilling {
    return invoice.statusEnum == FaturaStatus.FATURADO;
  }

  @override
  bool get hasSolicitade {
    return invoice.statusEnum == FaturaStatus.FATURAMENTO_SOLICITADO;
  }
}
