import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../design-system/tokens.dart';
import '../../../design-system/ui/button.dart';
import '../../../design-system/ui/modal.dart';
import '../../../models/editable_form_arguments.dart';
import '../../../models/invoice.dart';
import '../../../shared/components/toast.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/event_trigger.dart';
import '../../../support/utils/localize.dart';
import '../../client_flow/select_client/select_client_view_controller.dart';
import '../../home/home_factory.dart';
import '../billing_date/invoice_date_view_controller.dart';
import '../invoice_factory.dart';
import 'invoice_details_view.dart';

abstract class InvoiceDetailsProtocol extends InvoiceDetailsViewModelProtocol {
  void Function()? onTapCreateInvoice;
  void Function()? onTapCancelInvoice;
  void Function(Invoice invoice)? onTapAmount;
  void Function(Invoice invoice)? onTapDescription;
  void Function(Invoice invoice)? onTapBillingDate;
  void Function()? onSuccessCreateInvoice;
  void Function()? onSuccessCancelInvoice;
  void Function()? onSuccessResendEmail;
  void Function()? showModalExpiredInvoice;
  void Function(String error)? onFailureCreateInvoice;
  void Function(String error)? onFailureCancelInvoice;
  void Function(String error)? onFailureResendEmail;
  void Function()? onFailureDownloadDocument;
  void Function()? onDigitalCertificateExpired;
  void Function()? showModalTributeAlert;
  void Function(String error)? onFailureLoadInvoices;
  void Function(String error)? onFailureLoadProvisionedInvoiceTribute;
  void Function(Invoice invoice)? onTapClient;

  Future<void> createInvoice();
  void deleteInvoice();
  void disposeListener();
  void addScrollListener();
  void onRefresh();
  void getProvisionedInvoiceTribute();
  void resendEmail();
}

class InvoiceDetailsViewController extends StatefulWidget {
  final InvoiceDetailsProtocol viewModel;

  const InvoiceDetailsViewController({super.key, required this.viewModel});

  @override
  State<InvoiceDetailsViewController> createState() =>
      _InvoiceDetailsViewControllerState();
}

class _InvoiceDetailsViewControllerState
    extends State<InvoiceDetailsViewController> {
  final l10n = Localize.instance.l10n;

  @override
  void initState() {
    super.initState();
    _bind();
    EventTrigger.triggerEvent(event: Event.visualizouDetalheNotaFiscal);
    widget.viewModel.addScrollListener();
  }

  @override
  void dispose() {
    widget.viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InvoiceDetailsView(viewModel: widget.viewModel);
  }

  void _bind() {
    final l10n = Localize.instance.l10n;

    widget.viewModel.showModalTributeAlert = () {
      final approximateTributeValue = widget.viewModel.totalProvisionedTribute;

      final formatMonth = DateFormat('MMMM', 'pt_BR').format(DateTime.now());

      String capitalize(String s) => s[0].toUpperCase() + s.substring(1);

      final currentMonth = capitalize(formatMonth);

      showModalBottomSheet(
        context: context,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
        backgroundColor: Colors.white,
        isScrollControlled: true,
        builder: (context) {
          return Padding(
            padding: const EdgeInsets.fromLTRB(28, 16, 28, 40),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Tokens.colors.neutral.s300,
                      borderRadius: BorderRadius.all(
                          Radius.circular(Tokens.borderRadius.r20)),
                    ),
                    height: Tokens.spacing.s4,
                    width: Tokens.spacing.s56,
                  ),
                ),
                SizedBox(height: Tokens.spacing.s16),
                Text(
                  'Sua nota fiscal foi solicitada!',
                  style: Tokens.typography.heading02Bold.copyWith(
                    color: Tokens.colors.neutralDark.s700,
                  ),
                ),
                SizedBox(height: Tokens.spacing.s8),
                Text(
                  'Até o momento, voce tem cerca de $approximateTributeValue em tributos a serem pagos no próximo mês. As guias com os valores totais estarão disponíveis na aba tributos até o dia 20 de $currentMonth para você pagar de forma simples e rápida.',
                  style: Tokens.typography.paragraph01Regular.copyWith(
                    color: Tokens.colors.neutralDark.s500,
                  ),
                ),
                SizedBox(height: Tokens.spacing.s24),
                ButtonWidget(
                    text: 'Confirmar',
                    onPressed: () async {
                      Navigator.pop(context);
                    })
              ],
            ),
          );
        },
      );
    };

    widget.viewModel.onSuccessCreateInvoice = () {
      ScaffoldMessenger.of(context).showSnackBar(
        ToastAlerts.successMessage(
            message: l10n.alertInvoiceDetatilsSuccessBillingMessage),
      );

      Navigator.of(context).popUntil((route) {
        final routeName = route.settings.name;
        return routeName == InvoiceFactory.invoiceListRoute ||
            routeName == HomeFactory.route;
      });

      widget.viewModel.onRefresh();
    };

    widget.viewModel.onSuccessCancelInvoice = () {
      Navigator.pop(context);
    };

    widget.viewModel.onSuccessResendEmail = () {
      ScaffoldMessenger.of(context).showSnackBar(
          ToastAlerts.successMessage(message: l10n.invoiceResendEmail));
    };

    widget.viewModel.onFailureCreateInvoice = (error) {
      ScaffoldMessenger.of(context)
          .showSnackBar(ToastAlerts.failureMessage(message: error));
    };

    widget.viewModel.onFailureCancelInvoice = (error) {
      ScaffoldMessenger.of(context)
          .showSnackBar(ToastAlerts.failureMessage(message: error));
    };

    widget.viewModel.onFailureResendEmail = (error) {
      ScaffoldMessenger.of(context)
          .showSnackBar(ToastAlerts.failureMessage(message: error));
    };

    widget.viewModel.onFailureLoadProvisionedInvoiceTribute = (error) {
      ScaffoldMessenger.of(context)
          .showSnackBar(ToastAlerts.failureMessage(message: error));
    };

    widget.viewModel.onFailureLoadInvoices = (error) {
      showDefaultBottomSheet(
        context: context,
        title: l10n.alertTryAgainLaterTitle,
        iconPath: Constants.icRedClosePath,
        message: error,
        cancelButtonLabel: l10n.closeLabel,
        onTapCancelButton: Navigator.of(context).pop,
      );
    };

    widget.viewModel.onTapCreateInvoice = () {
      showModal(
        context: context,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Criar Nota Fiscal',
              style: Tokens.typography.heading02Bold.copyWith(
                color: Tokens.colors.neutralDark.s700,
              ),
            ),
            SizedBox(height: Tokens.spacing.s8),
            Text(
              'Se você tiver alguma dúvida sobre o cancelamento de nota fiscal entre em contato com o nosso suporte.',
              style: Tokens.typography.paragraph01Regular.copyWith(
                color: Tokens.colors.neutralDark.s500,
              ),
            ),
            SizedBox(height: Tokens.spacing.s24),
            ButtonWidget(
              text: 'Continuar',
              onPressed: () async {
                Navigator.pop(context);
                await widget.viewModel.createInvoice();
              },
            ),
          ],
        ),
      );
    };

    widget.viewModel.onTapCancelInvoice = () {
      showModal(
        context: context,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.invoiceDetailsInvoiceCancelLabel,
              style: Tokens.typography.heading02Bold.copyWith(
                color: Tokens.colors.neutralDark.s700,
              ),
            ),
            SizedBox(height: Tokens.spacing.s8),
            Text(
              l10n.invoiceDetailsQuestionAboutCancellationLabel,
              style: Tokens.typography.paragraph01Regular.copyWith(
                color: Tokens.colors.neutralDark.s500,
              ),
            ),
            SizedBox(height: Tokens.spacing.s24),
            ButtonWidget(
              text: l10n.invoiceDetailsIWantInputTitle,
              onPressed: () {
                widget.viewModel.deleteInvoice();
                Navigator.pop(context);
              },
            ),
            SizedBox(height: Tokens.spacing.s8),
            ButtonWidget(
              text: l10n.invoiceDetailsIDontWantInputTitle,
              isFill: false,
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      );
    };

    widget.viewModel.showModalExpiredInvoice = () {
      showDefaultBottomSheet(
        context: context,
        height: 224,
        title: l10n.invoiceDetailsAttentionLabel,
        message: l10n.invoiceDetailsCancellationDaysLabel,
        confirmButtonLabel: l10n.invoiceDetailsOkInputTitle,
        onTapConfirmButton: Navigator.of(context).pop,
      );
    };

    widget.viewModel.onTapAmount = (invoice) {
      final arguments =
          EditableFormArgument<Invoice>(value: invoice, isEditable: true);

      Navigator.pushNamed(context, InvoiceFactory.invoiceAmountRoute,
              arguments: arguments)
          .then((_) {
        widget.viewModel.onRefresh();
      });
    };

    widget.viewModel.onTapClient = (invoice) {
      Navigator.pushNamed(context, SelectClientViewController.route);
    };

    widget.viewModel.onTapDescription = (invoice) {
      final arguments =
          EditableFormArgument<Invoice>(value: invoice, isEditable: true);

      Navigator.pushNamed(context, InvoiceFactory.invoiceDescriptionEditRoute,
              arguments: arguments)
          .then((_) {
        widget.viewModel.onRefresh();
      });
    };

    widget.viewModel.onTapBillingDate = (invoice) {
      final arguments = EditableFormArgument(value: invoice, isEditable: true);
      Navigator.pushNamed(context, InvoiceDateViewController.route,
              arguments: arguments)
          .then((_) {
        widget.viewModel.onRefresh();
      });
    };

    widget.viewModel.onFailureDownloadDocument = () {
      ScaffoldMessenger.of(context).showSnackBar(
        ToastAlerts.failureMessage(
            message: l10n.alertInvoiceDetailsFailureDownloadDocumentMessage),
      );
    };

    widget.viewModel.onDigitalCertificateExpired = () {
      showDefaultBottomSheet(
        context: context,
          iconPath: Constants.icAttention,
          title: l10n.homeViewDigitalCertificateExpiredAlertTitle,
          message: l10n.homeViewDigitalCertificateExpiredMessage,
          confirmButtonLabel: l10n.homeViewDigitalCertificateConfirm,
          buttonFontSize: 16,
          titleFontSize: 20,
          onTapConfirmButton: _onTapIssueDigitalCertificate,
          height: 425,
          actionSpacingTop: 8,
          actionSpacingBottom: 16);
    };
  }

  Future<void> _onTapIssueDigitalCertificate() async {
    const whatsappUrl =
        'https://wa.me/${Constants.whatsappDigigitalCertificateIssuer}';

    final canLaunchWhatsapp = await canLaunchUrl(Uri.parse(whatsappUrl));

    await EventTrigger.triggerEvent(
        event: Event.clicouEmEmitirCertificadoDigital);

    if (!mounted) {
      return;
    }

    if (!canLaunchWhatsapp) {
      Navigator.of(context).pop();

      showDefaultBottomSheet(
        context: context,
        title: l10n.alertTryAgainLaterTitle,
        iconPath: Constants.icRedClosePath,
        message: l10n.alertTryAgainLaterTitle,
        cancelButtonLabel: l10n.closeLabel,
        onTapCancelButton: Navigator.of(context).pop,
      );

      return;
    }

    Navigator.of(context).pop();

    await launchUrl(Uri.parse(whatsappUrl));
  }
}
