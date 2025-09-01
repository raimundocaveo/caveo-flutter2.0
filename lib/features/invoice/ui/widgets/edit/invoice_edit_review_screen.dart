import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import '../../../../../design-system/tokens.dart';
import '../../../../../design-system/ui/button.dart';
import '../../../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../../../support/extensions/router_page_up_transition_extension.dart';
import '../../../../../support/utils/app_routes.dart';
import '../../../../../support/utils/constants.dart';
import '../../../../loading_state/ui/widgets/loading_screen.dart';
import '../../../data/repository/create_invoice_repository.dart';
import '../../../data/services/create_invoice_gateway_impl.dart';
import '../../viewmodel/invoice_form_viewmodel.dart';
import '../../viewmodel/invoice_viewmodel.dart';
import '../invoice_form_widget.dart';

class InvoiceEditReviewScreen extends StatefulWidget {
  const InvoiceEditReviewScreen({
    super.key,
  });

  @override
  State<InvoiceEditReviewScreen> createState() => _InvoiceReviewScreenState();
}

class _InvoiceReviewScreenState extends State<InvoiceEditReviewScreen> {
  @override
  Widget build(BuildContext context) {
    final invoiceViewModel = context.watch<InvoiceFormViewModel>();

    void handleEmissionSuccess(BuildContext context) {
      Navigator.of(context).pushNamedAndRemoveUntil(
        AppRoutes.invoiceDetail,
        ModalRoute.withName(AppRoutes.invoice),
        arguments: {
          'id': invoiceViewModel.invoice.id,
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

    return InvoiceFormWidget(
      title: 'Você está editando a nota fiscal, revise antes de confirmar',
      description:
          'Antes de confirmar garanta que todas as informações estão corretas para a emissão da nota.',
      actions: SafeArea(
        minimum: EdgeInsets.only(bottom: Tokens.spacing.s48),
        child: AnimatedBuilder(
          animation: invoiceViewModel.updateInvoiceCommand,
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
                      text: 'Confirmar alterações',
                      isLoading:
                          invoiceViewModel.updateInvoiceCommand.isRunning,
                      isDisabled:
                          invoiceViewModel.updateInvoiceCommand.isRunning,
                      onPressed: () {
                        final validating = invoiceViewModel.invoice.validate();

                        if (validating.isError()) {
                          showDefaultBottomSheet(
                            title: validating.exceptionOrNull()?.toString() ??
                                'Erro ao validar',
                            iconPath: Constants.icRedClosePath,
                            cancelButtonLabel: 'Fechar',
                            onTapCancelButton: Navigator.of(context).pop,
                          );
                          return;
                        }
                        invoiceViewModel.updateInvoiceCommand.execute(
                          timeout: const Duration(seconds: 10),
                        );
                        Navigator.of(context).push(
                          context.createPageUpTransition(
                            AnimatedBuilder(
                              animation: invoiceViewModel.updateInvoiceCommand,
                              builder: (context, snapshot) {
                                return LoadingScreen(
                                  listenable:
                                      invoiceViewModel.updateInvoiceCommand,
                                  command:
                                      invoiceViewModel.updateInvoiceCommand,
                                  onCallback: () =>
                                      handleEmissionSuccess(context),
                                  onErrorTitle: 'Erro na edição',
                                  onErrorDescription: _getErrorMessage(
                                    invoiceViewModel.updateInvoiceCommand.value,
                                  ),
                                  onSuccessTitle:
                                      'Nota atualizada com sucesso!',
                                  onSuccessDescription:
                                      'Sua nota fiscal foi atualizada com sucesso',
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
                      text: 'Não desta vez',
                      onPressed: () {
                        Navigator.of(context).popUntil(
                          (route) => route.settings.name == AppRoutes.invoice,
                        );
                      },
                    )
                  ],
                ));
          },
        ),
      ),
    );
  }

  String _getErrorMessage(
    CommandState<Unit> createInvoiceResult,
  ) {
    if (createInvoiceResult is! FailureCommand) {
      return '';
    }

    final result = (createInvoiceResult as FailureCommand?)?.error;
    if (result is InvoiceAlreadyExistsError) {
      return result.message;
    }
    return 'Não conseguimos fazer a atualização da nota fiscal, entre em contato com nosso atendimento para resolvermos esse problema.';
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
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Tokens.typography.paragraph02Medium.copyWith(
                    color: Tokens.colors.neutralDark.s500,
                  ),
                ),
                SizedBox(height: Tokens.spacing.s8),
                Text(
                  description,
                  style: Tokens.typography.paragraph01Medium.copyWith(
                    color: Tokens.colors.neutralDark.s500,
                  ),
                ),
              ],
            ),
            const Spacer(),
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
