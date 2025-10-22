import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:result_command/result_command.dart';
import '../../../../../design-system/tokens.dart';
import '../../../../../design-system/ui/button.dart';
import '../../../../../design-system/ui/tray/tray_widget.dart';
import '../../../../../support/extensions/router_page_up_transition_extension.dart';
import '../../../../../support/utils/accounting_app_routes.dart';
import '../../../../loading_state/ui/widgets/loading_screen.dart';
import '../../../data/repository/create_invoice_repository.dart';
import '../../../data/services/create_invoice_gateway_impl.dart';
import '../../../domain/entities/invoice.dart';
import '../../model/invoice_detail.dart';
import '../../viewmodel/invoice_form_viewmodel.dart';
import '../../viewmodel/invoice_viewmodel.dart';
import '../invoice_form_widget.dart';

class InvoiceDuplicateReviewScreen extends StatefulWidget {
  const InvoiceDuplicateReviewScreen({
    super.key,
  });

  @override
  State<InvoiceDuplicateReviewScreen> createState() =>
      _InvoiceReviewScreenState();
}

class _InvoiceReviewScreenState extends State<InvoiceDuplicateReviewScreen> {
  @override
  Widget build(BuildContext context) {
    final invoiceViewModel = context.watch<InvoiceFormViewModel>();

    late final InvoiceDetail originalInvoice = (ModalRoute.of(context)
        ?.settings
        .arguments as Map<String, dynamic>?)?['invoice'];

    void handleEmissionSuccess(BuildContext context) {
      final output = invoiceViewModel.createInvoiceCommand.value
          as SuccessCommand<CreateInvoiceRepositoryOutput>;

      Navigator.of(context).pushNamedAndRemoveUntil(
        AccountingAppRoutes.invoiceDetail,
        ModalRoute.withName(AccountingAppRoutes.invoice),
        arguments: {
          'id': output.value.invoiceId.toString(),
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
      title: 'Você está duplicando a nota fiscal, revise antes de emitir',
      description:
          'Você está pegando as mesmas informações da nota fiscal anterior, você pode trocar qualquer informação abaixo e emitir a nota fiscal.',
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
                    isLoading: invoiceViewModel.createInvoiceCommand.isRunning,
                    isDisabled: invoiceViewModel.createInvoiceCommand.isRunning,
                    onPressed: () {
                      if (invoiceViewModel.isTheSameInvoice(originalInvoice)) {
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          elevation: 0,
                          builder: (_) {
                            return TrayWidget(
                              children: [
                                Text(
                                  'Você não pode duplicar essa nota',
                                  style:
                                      Tokens.typography.heading01Bold.copyWith(
                                    color: Tokens.colors.neutralDark.s600,
                                  ),
                                ),
                                SizedBox(height: Tokens.spacing.s8),
                                Text(
                                  'Para emitir esta nota fiscal, é necessário alterar a data, o cliente, a descrição ou o valor, pois os dados estão iguais a uma nota já existente.',
                                  style: Tokens.typography.paragraph01Regular
                                      .copyWith(
                                    color: Tokens.colors.neutralDark.s500,
                                  ),
                                ),
                                SizedBox(height: Tokens.spacing.s24),
                                ButtonWidget(
                                  text: 'Desejo alterar',
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                  },
                                ),
                                SizedBox(height: Tokens.spacing.s12),
                                ButtonWidget(
                                  variant: ButtonVariant.secondary,
                                  text: 'Cancelar',
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                  },
                                ),
                              ],
                            );
                          },
                        );

                        return;
                      }

                      invoiceViewModel.createInvoiceCommand.execute(
                        timeout: const Duration(seconds: 10),
                      );

                      Navigator.of(context).push(
                        context.createPageUpTransition(
                          AnimatedBuilder(
                            animation: invoiceViewModel.createInvoiceCommand,
                            builder: (context, snapshot) {
                              return LoadingScreen(
                                listenable:
                                    invoiceViewModel.createInvoiceCommand,
                                command: invoiceViewModel.createInvoiceCommand,
                                onCallback: () =>
                                    handleEmissionSuccess(context),
                                onErrorTitle: 'Erro na duplicação',
                                onErrorDescription: _getErrorMessage(
                                  invoiceViewModel.createInvoiceCommand.value,
                                ),
                                onSuccessTitle: 'Nota emitida com sucesso!',
                                onSuccessDescription:
                                    'Sua nota fiscal foi emitida com sucesso',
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
                      Navigator.of(context).popUntil(
                        (route) =>
                            route.settings.name == AccountingAppRoutes.invoice,
                      );
                    },
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  String _getErrorMessage(
      CommandState<CreateInvoiceRepositoryOutput> createInvoiceResult) {
    if (createInvoiceResult is! FailureCommand) {
      return '';
    }

    final result = (createInvoiceResult as FailureCommand?)?.error;
    if (result is InvoiceAlreadyExistsError) {
      return result.message;
    }
    return 'Não conseguimos fazer a duplicação da nota fiscal, entre em contato com nosso atendimento para resolvermos esse problema.';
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
