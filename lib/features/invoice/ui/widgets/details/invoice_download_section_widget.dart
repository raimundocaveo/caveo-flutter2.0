import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../../design-system/tokens.dart';
import '../../../../../design-system/ui/button.dart';
import '../../../../../design-system/ui/tray/tray_widget.dart';
import '../../viewmodel/invoice_detail_viewmodel.dart';
import 'invoice_download_item_widget.dart';

class InvoiceDownloadSectionWidget extends StatefulWidget {
  const InvoiceDownloadSectionWidget({super.key});

  @override
  State<InvoiceDownloadSectionWidget> createState() =>
      _InvoiceDownloadSectionWidgetState();
}

class _InvoiceDownloadSectionWidgetState
    extends State<InvoiceDownloadSectionWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Visibility(
          visible: context.watch<InvoiceDetailViewModel>().canDownloadPDF,
          child: _PDFSection(),
        ),
        SizedBox(
          height: Tokens.spacing.s8,
        ),
        Visibility(
          visible: context.watch<InvoiceDetailViewModel>().canDownloadXML,
          child: _XMLSection(),
        ),
        SizedBox(
          height: Tokens.spacing.s8,
        ),
        Visibility(
          visible: context.watch<InvoiceDetailViewModel>().canDownloadRANFS,
          child: _RanfsSection(),
        ),
        Visibility(
          visible: context.watch<InvoiceDetailViewModel>().canResendInvoice,
          child: _ResendInvoiceEmail(),
        ),
      ],
    );
  }
}

class _ResendInvoiceEmail extends StatefulWidget {
  @override
  State<_ResendInvoiceEmail> createState() => _ResendInvoiceEmailState();
}

class _ResendInvoiceEmailState extends State<_ResendInvoiceEmail> {
  late InvoiceDetailViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = context.read<InvoiceDetailViewModel>();

    viewModel.resendInvoiceCommand.addListener(_listenable);
  }

  void _listenable() {
    if (viewModel.resendInvoiceCommand.value.isSuccess) {
      context.pop();

      viewModel.resendInvoiceCommand.reset();
    }
  }

  @override
  void dispose() {
    viewModel.resendInvoiceCommand.removeListener(_listenable);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<InvoiceDetailViewModel>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InvoiceDownloadItemWidget(
          label: 'Reenviar nota fiscal',
          onTap: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              elevation: 0,
              builder: (context) {
                return TrayWidget(
                  children: [
                    Text(
                      'Reenviar nota fiscal',
                      style: Tokens.typography.heading01Bold.copyWith(
                        color: Tokens.colors.neutralDark.s700,
                      ),
                    ),
                    SizedBox(height: Tokens.spacing.s12),
                    RichText(
                      text: TextSpan(
                        style: Tokens.typography.paragraph01Regular.copyWith(
                          color: Tokens.colors.neutralDark.s500,
                        ),
                        children: handleSendInvoiceText(viewModel),
                      ),
                    ),
                    SizedBox(height: Tokens.spacing.s24),
                    AnimatedBuilder(
                      animation: viewModel.resendInvoiceCommand,
                      builder: (context, snapshot) {
                        return Visibility(
                          visible: !viewModel.isSendAttemptingLimitExceeded,
                          child: ButtonWidget(
                            isDisabled: viewModel
                                    .resendInvoiceCommand.value.isRunning ||
                                viewModel.isSendAttemptingLimitExceeded,
                            isLoading:
                                viewModel.resendInvoiceCommand.value.isRunning,
                            onPressed: viewModel.resendInvoiceCommand.execute,
                            text: 'Confirmar',
                          ),
                        );
                      },
                    ),
                    SizedBox(height: Tokens.spacing.s12),
                    ButtonWidget(
                      variant: viewModel.isSendAttemptingLimitExceeded
                          ? ButtonVariant.primary
                          : ButtonVariant.secondary,
                      onPressed: () {
                        context.pop();

                        viewModel.resendInvoiceCommand.reset();
                      },
                      text: 'Fechar',
                    ),
                  ],
                );
              },
            );
          },
        ),
      ],
    );
  }

  List<InlineSpan> handleSendInvoiceText(InvoiceDetailViewModel viewModel) {
    if (viewModel.isSendAttemptingLimitExceeded) {
      return [
        TextSpan(
          text: 'Limite de tentativas de envio atingido.',
          style: Tokens.typography.paragraph01Regular.copyWith(
            color: Tokens.colors.neutralDark.s500,
          ),
        )
      ];
    }

    return [
      const TextSpan(text: 'Deseja reenviar a nota fiscal para o e-mail '),
      TextSpan(
        text: viewModel.invoice?.serviceRecipient.email ?? '',
        style: Tokens.typography.paragraph01Regular.copyWith(
          color: Tokens.colors.neutralDark.s500,
        ),
      ),
      const TextSpan(text: '?'),
    ];
  }
}

class _PDFSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<InvoiceDetailViewModel>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InvoiceDownloadItemWidget(
          label: 'Baixar nota em PDF',
          onTap: () {
            viewModel.downloadFileCommand
                .execute(viewModel.invoice?.pdfFileUrl);
          },
        ),
        SizedBox(
          height: Tokens.spacing.s8,
        ),
        Divider(
          height: 1,
          color: Tokens.colors.neutralDark.s50,
        ),
      ],
    );
  }
}

class _RanfsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<InvoiceDetailViewModel>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InvoiceDownloadItemWidget(
          label: 'Baixar RANFS',
          onTap: () {
            viewModel.downloadFileCommand
                .execute(viewModel.invoice?.ranfsFileUrl);
          },
        ),
        SizedBox(
          height: Tokens.spacing.s8,
        ),
        Divider(
          height: 1,
          color: Tokens.colors.neutralDark.s50,
        ),
      ],
    );
  }
}

class _XMLSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<InvoiceDetailViewModel>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InvoiceDownloadItemWidget(
          label: 'Baixar nota em XML',
          onTap: () {
            viewModel.downloadFileCommand.execute(
              viewModel.invoice?.xmlFileUrl,
            );
          },
        ),
        SizedBox(
          height: Tokens.spacing.s8,
        ),
        Divider(
          height: 1,
          color: Tokens.colors.neutralDark.s50,
        ),
      ],
    );
  }
}
