import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../../design-system/tokens.dart';
import '../../../../../design-system/ui/button.dart';
import '../../../../../design-system/ui/tray/tray_widget.dart';
import '../../../../../support/extensions/double_formatter.dart';
import '../../../../../support/extensions/string_formatter.dart';
import '../../../../../support/utils/app_routes.dart';
import '../../../../home/home/widgets/header_background_widget.dart';
import '../../viewmodel/invoice_detail_viewmodel.dart';
import '../../viewmodel/invoice_form_viewmodel.dart';
import '../../viewmodel/invoice_viewmodel.dart';
import 'about_invoice_widget.dart';
import 'about_payer_service.dart';
import 'about_service_location.dart';
import 'about_user_service.dart';
import 'invoice_detail_widget.dart';
import 'invoice_download_section_widget.dart';
import 'invoice_status_label_widget.dart';

class InvoiceDetailScreen extends StatefulWidget {
  const InvoiceDetailScreen({
    super.key,
  });

  @override
  State<InvoiceDetailScreen> createState() => _InvoiceDetailScreenState();
}

class _InvoiceDetailScreenState extends State<InvoiceDetailScreen> {
  late InvoiceDetailViewModel viewModel;
  late String? invoiceId;

  late final isEmitSuccess = (ModalRoute.of(context)?.settings.arguments
          as Map<String, dynamic>?)?['emitSuccess'] as bool? ??
      false;

  @override
  void initState() {
    super.initState();
    viewModel = Provider.of<InvoiceDetailViewModel>(context, listen: false);

    viewModel.cancelInvoiceCommand.addListener(_listenerCancel);
    viewModel.getInvoiceCommand.addListener(_listener);
    WidgetsBinding.instance.addPostFrameCallback((_) => runGetDetails());
  }

  void runGetDetails() {
    final params =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    invoiceId = params?['id'] as String?;

    if (invoiceId == null) {
      return navigateToErrorScreen();
    }

    viewModel.getInvoiceCommand.execute(invoiceId!);
  }

  void navigateToErrorScreen() {
    Navigator.of(context).pushNamed(
      AppRoutes.error,
      arguments: {
        'title': 'Erro ao buscar nota fiscal',
        'message': 'Não foi possível carregar os detalhes da nota fiscal.',
        'onError': () {
          Navigator.of(context).popUntil(
            ModalRoute.withName(AppRoutes.invoice),
          );
        }
      },
    );
  }

  void _listenerCancel() {
    if (viewModel.cancelInvoiceCommand.value.isFailure) {
      return navigateToErrorScreen();
    }

    if (viewModel.cancelInvoiceCommand.value.isSuccess) {
      Future.microtask(() {
        if (!mounted) return;
        context.read<InvoiceViewModel>().pagingController.refresh();
      });

      context.pop();

      return runGetDetails();
    }
  }

  void _listener() {
    if (viewModel.getInvoiceCommand.value.isFailure) {
      return navigateToErrorScreen();
    }
  }

  @override
  void dispose() {
    viewModel.getInvoiceCommand.removeListener(_listener);
    viewModel.cancelInvoiceCommand.removeListener(_listenerCancel);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<InvoiceDetailViewModel>();
    return Scaffold(
      backgroundColor: Tokens.colors.lightBackground.s50,
      body: RefreshIndicator(
        backgroundColor: Tokens.colors.lightBackground.s50,
        onRefresh: () async {
          runGetDetails();
        },
        child: SingleChildScrollView(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).padding.bottom + Tokens.spacing.s80,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppBar(
                leading: IconButton(
                  icon: Icon(
                    isEmitSuccess ? Icons.close : Icons.arrow_back,
                    color: Colors.white,
                  ),
                  onPressed: () {
                    context.pop();
                  },
                ),
                foregroundColor: Colors.white,
                backgroundColor: Tokens.colors.darkBackground.s500,
                title: Text(
                  'Detalhes da nota',
                  style: Tokens.typography.heading02Medium
                      .copyWith(color: Colors.white),
                ),
              ),
              AnimatedBuilder(
                animation: viewModel.getInvoiceCommand,
                builder: (context, snapshot) {
                  return Skeletonizer(
                    enabled: viewModel.getInvoiceCommand.value.isRunning,
                    child: HeaderBackgroundWidget(
                      alignment: Alignment.topCenter,
                      children: [
                        SizedBox(
                          height: Tokens.spacing.s20,
                        ),
                        const _Icon(),
                        SizedBox(
                          height: Tokens.spacing.s16,
                        ),
                        const InvoiceStatusLabelWidget(),
                        SizedBox(
                          height: Tokens.spacing.s16,
                        ),
                        Text(
                          viewModel.invoice?.amount.toMoney() ?? '-',
                          style: Tokens.typography.display01SemiBold.copyWith(
                            color: Tokens.colors.lightBackground.s50,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(
                          height: Tokens.spacing.s8,
                        ),
                        const InvoiceDetailWidget()
                      ],
                    ),
                  );
                },
              ),
              Container(
                decoration: BoxDecoration(
                  color: Tokens.colors.neutralLight.s50,
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: Tokens.spacing.s20,
                    vertical: Tokens.spacing.s20,
                  ),
                  child: AnimatedBuilder(
                    animation: viewModel.getInvoiceCommand,
                    builder: (context, snapshot) {
                      return Skeletonizer(
                        enabled: viewModel.getInvoiceCommand.value.isRunning,
                        child: Column(
                          children: [
                            const AboutInvoiceWidget(),
                            SizedBox(
                              height: Tokens.spacing.s20,
                            ),
                            Divider(
                              color: Tokens.colors.darkBackground.s50,
                            ),
                            SizedBox(
                              height: Tokens.spacing.s20,
                            ),
                            const AboutPayerService(),
                            SizedBox(
                              height: Tokens.spacing.s20,
                            ),
                            Divider(
                              color: Tokens.colors.darkBackground.s50,
                            ),
                            SizedBox(
                              height: Tokens.spacing.s20,
                            ),
                            const AboutUserServiceWidget(),
                            SizedBox(
                              height: Tokens.spacing.s20,
                            ),
                            Divider(
                              color: Tokens.colors.darkBackground.s50,
                            ),
                            SizedBox(
                              height: Tokens.spacing.s20,
                            ),
                            const AboutServiceLocation(),
                            SizedBox(
                              height: Tokens.spacing.s20,
                            ),
                            Divider(
                              color: Tokens.colors.darkBackground.s50,
                            ),
                            Visibility(
                              visible: viewModel.canDownloadFile(),
                              child: const InvoiceDownloadSectionWidget(),
                            ),
                            SizedBox(
                              height: Tokens.spacing.s80,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Tokens.colors.neutralLight.s50,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(Tokens.spacing.s16),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.07),
              blurRadius: 15,
            ),
          ],
        ),
        child: AnimatedBuilder(
          animation: Listenable.merge([
            viewModel.getInvoiceCommand,
            viewModel.cancelInvoiceCommand,
          ]),
          builder: (context, snapshot) {
            return Skeletonizer(
              enabled: viewModel.getInvoiceCommand.value.isRunning,
              child: SafeArea(
                minimum: EdgeInsets.all(Tokens.spacing.s20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Visibility(
                      visible: viewModel.canDuplicateInvoice,
                      child: ButtonWidget(
                        text: 'Duplicar nota fiscal',
                        onPressed: () {
                          final formViewModel =
                              Provider.of<InvoiceFormViewModel>(
                            context,
                            listen: false,
                          );

                          try {
                            formViewModel.update =
                                viewModel.duplicateInvoiceEntity();
                            formViewModel.formMode = FormMode.duplicate;
                            Navigator.pushNamed(
                              context,
                              AppRoutes.invoiceDuplicateReview,
                              arguments: {'invoice': viewModel.invoice},
                            );
                          } on ArgumentError {
                            navigateToErrorScreen();
                          } on Exception {
                            navigateToErrorScreen();
                          }
                        },
                      ),
                    ),
                    Visibility(
                      visible: viewModel.canEditInvoice,
                      child: ButtonWidget(
                        text: 'Editar nota fiscal',
                        onPressed: () {
                          final vm = Provider.of<InvoiceFormViewModel>(
                            context,
                            listen: false,
                          );

                          try {
                            vm.update = viewModel.editInvoiceEntity();
                            vm.formMode = FormMode.edit;
                            Navigator.pushNamed(
                              context,
                              AppRoutes.invoiceEditReview,
                            );
                          } on ArgumentError {
                            navigateToErrorScreen();
                          } on Exception {
                            navigateToErrorScreen();
                          }
                        },
                      ),
                    ),
                    Visibility(
                      visible: viewModel.canCancelInvoice,
                      child: SizedBox(
                        height: Tokens.spacing.s12,
                      ),
                    ),
                    Visibility(
                      visible: viewModel.canCancelInvoice,
                      child: ButtonWidget(
                        isLoading:
                            viewModel.cancelInvoiceCommand.value.isRunning,
                        variant: ButtonVariant.secondary,
                        text: viewModel.getCancelButtonLabel(),
                        onPressed: () {
                          final invoiceId = viewModel.invoice?.id;
                          if (invoiceId == null) {
                            navigateToErrorScreen();
                            return;
                          }
                          unawaited(HapticFeedback.heavyImpact());
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            elevation: 0,
                            builder: (_) {
                              return TrayWidget(
                                children: [
                                  Text(
                                    'Tem certeza que deseja cancelar a nota?',
                                    style: Tokens.typography.heading01Bold
                                        .copyWith(
                                      color: Tokens.colors.neutralDark.s600,
                                    ),
                                  ),
                                  SizedBox(
                                    height: Tokens.spacing.s12,
                                  ),
                                  Text(
                                    'Você está tentando cancelar a nota no valor de ${viewModel.invoice?.amount.toMoney() ?? '-'} para o cliente ${viewModel.invoice?.serviceRecipient.name ?? 'N/a'}. Confirma que deseja cancelar?',
                                    style: Tokens.typography.paragraph01Regular
                                        .copyWith(
                                      color: Tokens.colors.neutralDark.s500,
                                    ),
                                  ),
                                  SizedBox(
                                    height: Tokens.spacing.s20,
                                  ),
                                  AnimatedBuilder(
                                      animation: viewModel.cancelInvoiceCommand,
                                      builder: (context, snapshot) {
                                        return ButtonWidget(
                                          variant: ButtonVariant.error,
                                          isDisabled: viewModel
                                              .cancelInvoiceCommand
                                              .value
                                              .isRunning,
                                          text:
                                              viewModel.getCancelButtonLabel(),
                                          isLoading: viewModel
                                              .cancelInvoiceCommand
                                              .value
                                              .isRunning,
                                          onPressed: () {
                                            try {
                                              viewModel.cancelInvoiceCommand
                                                  .execute(
                                                invoiceId.toInteger(),
                                              );
                                            } on ArgumentError {
                                              navigateToErrorScreen();
                                            } on Exception {
                                              navigateToErrorScreen();
                                            }
                                          },
                                        );
                                      }),
                                  SizedBox(
                                    height: Tokens.spacing.s12,
                                  ),
                                  ButtonWidget(
                                    variant: ButtonVariant.secondary,
                                    text: 'Voltar',
                                    onPressed: () {
                                      context.pop();
                                    },
                                  ),
                                ],
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class TextOverflowWidget extends StatelessWidget {
  final String text;
  const TextOverflowWidget({
    super.key,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Tokens.typography.paragraph01Regular.copyWith(
        color: Tokens.colors.darkBackground.s500,
      ),
      textAlign: TextAlign.end,
      overflow: TextOverflow.ellipsis,
    );
  }
}

class _Icon extends StatelessWidget {
  const _Icon();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Tokens.colors.lightBackground.s50,
        shape: BoxShape.circle,
      ),
      padding: EdgeInsets.all(Tokens.spacing.s12),
      child: Icon(
        Icons.currency_exchange_outlined,
        size: 26,
        color: Tokens.colors.neutralDark.s500,
      ),
    );
  }
}

class ExpandableInfo extends StatefulWidget {
  final String buttonLabel;
  final Widget expandedContent;

  const ExpandableInfo({
    super.key,
    required this.buttonLabel,
    required this.expandedContent,
  });

  @override
  State<ExpandableInfo> createState() => _ExpandableInfoState();
}

class _ExpandableInfoState extends State<ExpandableInfo> {
  bool expanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextButton(
          onPressed: () => setState(() => expanded = !expanded),
          child: Text(
            widget.buttonLabel,
            style: Tokens.typography.paragraph01Regular.copyWith(
              color: Tokens.colors.brand.s500,
            ),
          ),
        ),
        AnimatedCrossFade(
          firstChild: const SizedBox.shrink(),
          secondChild: Padding(
            padding: EdgeInsets.only(top: Tokens.spacing.s8),
            child: widget.expandedContent,
          ),
          crossFadeState:
              expanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
          duration: const Duration(milliseconds: 200),
        ),
      ],
    );
  }
}
