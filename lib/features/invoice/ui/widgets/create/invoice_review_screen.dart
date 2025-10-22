import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:result_command/result_command.dart';
import '../../../../../design-system/tokens.dart';
import '../../../../../design-system/ui/button.dart';
import '../../../../../support/extensions/router_page_up_transition_extension.dart';
import '../../../../../support/utils/accounting_app_routes.dart';
import '../../../../loading_state/ui/widgets/loading_screen.dart';
import '../../../data/repository/create_invoice_repository.dart';
import '../../../data/services/create_invoice_gateway_impl.dart';
import '../../viewmodel/invoice_form_viewmodel.dart';
import '../../viewmodel/invoice_viewmodel.dart';
import '../invoice_form_widget.dart';

class InvoiceReviewScreen extends StatefulWidget {
  const InvoiceReviewScreen({super.key});

  @override
  State<InvoiceReviewScreen> createState() => _InvoiceReviewScreenState();
}

class _InvoiceReviewScreenState extends State<InvoiceReviewScreen> {
  late final InvoiceFormViewModel invoiceViewModel;

  @override
  void initState() {
    super.initState();
    invoiceViewModel = context.read<InvoiceFormViewModel>();
  }

  @override
  Widget build(BuildContext context) {
    final invoiceViewModel = context.watch<InvoiceFormViewModel>();

    void handleEmissionSuccess(BuildContext context) {
      final output = invoiceViewModel.createInvoiceCommand.value
          as SuccessCommand<CreateInvoiceRepositoryOutput>?;

      final id = output?.value.invoiceId;

      if (id == null) {
        Navigator.of(context).popUntil(
          (route) => route.settings.name == AccountingAppRoutes.invoice,
        );
      }

      Navigator.of(context).pushNamedAndRemoveUntil(
        AccountingAppRoutes.invoiceDetail,
        ModalRoute.withName(AccountingAppRoutes.invoice),
        arguments: {
          'id': id.toString(),
          'emitSuccess': true,
        },
      );

      Future.microtask(() {
        context.read<InvoiceViewModel>().getMostRecentCommand.execute();
      });

      Future.microtask(() {
        context.read<InvoiceViewModel>().pagingController.refresh();
      });
    }

    return PopScope(
      onPopInvoked: (didPop) {
        if (didPop) {
          invoiceViewModel.formMode = FormMode.create;
        }
      },
      child: InvoiceFormWidget(
        title: 'Revise as informações antes da emissão',
        description:
            'Antes de emitirmos garanta que todas as informações estão corretas para a emissão da nota.',
        actions: SafeArea(
          minimum: EdgeInsets.only(bottom: Tokens.spacing.s48),
          child: AnimatedBuilder(
            animation: invoiceViewModel.createInvoiceCommand,
            builder: (context, child) {
              return Padding(
                padding: EdgeInsets.only(
                  left: Tokens.spacing.s20,
                  right: Tokens.spacing.s20,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ButtonWidget(
                      text: 'Emitir nota fiscal',
                      isLoading:
                          invoiceViewModel.createInvoiceCommand.isRunning,
                      isDisabled:
                          invoiceViewModel.createInvoiceCommand.isRunning,
                      onPressed: () {
                        final validating = invoiceViewModel.invoice.validate();

                        if (validating.isError()) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                validating.exceptionOrNull()?.toString() ??
                                    'Erro ao validar nota fiscal',
                              ),
                            ),
                          );
                          return;
                        }

                        invoiceViewModel.createInvoiceCommand
                            .execute(timeout: const Duration(seconds: 10));
                        Navigator.of(context).push(
                          context.createPageUpTransition(
                            AnimatedBuilder(
                              animation: invoiceViewModel.createInvoiceCommand,
                              builder: (context, snapshot) {
                                return LoadingScreen(
                                  listenable:
                                      invoiceViewModel.createInvoiceCommand,
                                  command:
                                      invoiceViewModel.createInvoiceCommand,
                                  onCallback: () =>
                                      handleEmissionSuccess(context),
                                  onErrorTitle: 'Erro na emissão',
                                  onErrorDescription: _getErrorMessage(
                                    invoiceViewModel.createInvoiceCommand.value,
                                  ),
                                  onSuccessTitle:
                                      'Nota fiscal solicitada com sucesso!',
                                  onSuccessDescription:
                                      'Sua solicitação de emissão de nota fiscal foi feita com sucesso.',
                                );
                              },
                            ),
                          ),
                        );
                      },
                    ),
                    SizedBox(height: Tokens.spacing.s12),
                    ButtonWidget(
                      isFill: false,
                      text: 'Emitir em outro momento',
                      onPressed: () {
                        Navigator.of(context).popUntil((route) =>
                            route.settings.name == AccountingAppRoutes.invoice);
                      },
                    )
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  String _getErrorMessage(
    CommandState<CreateInvoiceRepositoryOutput> createInvoiceResult,
  ) {
    if (createInvoiceResult is! FailureCommand) {
      return '';
    }

    final result = (createInvoiceResult as FailureCommand?)?.error;
    if (result is InvoiceAlreadyExistsError) {
      return result.message;
    }
    return 'Não conseguimos fazer a emissão da nota fiscal, entre em contato com atendimento para resolvermos.';
  }
}

class InvoiceReviewItemWidget extends StatelessWidget {
  final String title;
  final String description;
  final VoidCallback onTapChange;
  final IconData icon;

  const InvoiceReviewItemWidget({
    super.key,
    required this.title,
    required this.description,
    required this.onTapChange,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTapChange,
      child: Padding(
        padding: EdgeInsets.symmetric(
            vertical: Tokens.spacing.s16, horizontal: Tokens.spacing.s20),
        child: Row(
          children: [
            Icon(
              icon,
              size: Tokens.spacing.s24,
              color: Tokens.colors.neutralDark.s500,
            ),
            SizedBox(width: Tokens.spacing.s12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Tokens.typography.paragraph02Regular.copyWith(
                      color: Tokens.colors.neutralDark.s500,
                    ),
                  ),
                  SizedBox(height: Tokens.spacing.s8),
                  Text(
                    description,
                    style: Tokens.typography.paragraph01Medium.copyWith(
                      color: Tokens.colors.neutralDark.s500,
                    ),
                    softWrap: true,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 5,
                  ),
                ],
              ),
            ),
            SizedBox(width: Tokens.spacing.s12),
            InkWell(
              onTap: onTapChange,
              child: Text(
                'Alterar',
                style: Tokens.typography.paragraph01Medium.copyWith(
                  color: Tokens.colors.brandGreen.s700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
