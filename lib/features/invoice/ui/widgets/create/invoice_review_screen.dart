import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../design-system/tokens.dart';
import '../../../../../design-system/ui/button.dart';
import '../../../../../design-system/ui/gradient_background/header_backgroud.dart';
import '../../../../../support/extensions/date_time_formatter.dart';
import '../../../../../support/extensions/double_formatter.dart';

import '../../../../../support/extensions/router_page_up_transition_extension.dart';
import '../../../../../support/utils/app_routes.dart';

import '../../../../loading_state/ui/widgets/loading_screen.dart';
import '../../viewmodel/invoice_viewmodel.dart';

class InvoiceReviewScreen extends StatefulWidget {
  const InvoiceReviewScreen({super.key});

  @override
  State<InvoiceReviewScreen> createState() => _InvoiceReviewScreenState();
}

class _InvoiceReviewScreenState extends State<InvoiceReviewScreen> {
  @override
  Widget build(BuildContext context) {
    final invoiceViewModel = context.watch<InvoiceViewModel>();

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HeaderBackground(
              titleColor: Tokens.colors.neutralLight.s500,
              title: 'Revise as informações antes da emissão',
              description:
                  'Antes de emitirmos garanta que todas as informações estão corretas para a emissão da nota.',
              descriptionColor: Tokens.colors.neutralLight.s600,
              backgroundColor: Tokens.colors.darkBackground.s500,
            ),
            SizedBox(height: Tokens.spacing.s20),
            Flex(
              direction: Axis.vertical,
              children: [
                InvoiceReviewItemWidget(
                  icon: Icons.local_hospital_outlined,
                  title: 'Cliente',
                  description: invoiceViewModel.invoice.payer.name,
                  onTapChange: () {
                    Navigator.of(context).pushNamed(
                      AppRoutes.businessPayer,
                      arguments: {
                        'isEditing': true,
                        'returnTo': AppRoutes.invoiceReview
                      },
                    );
                  },
                ),
                Divider(
                  color: Tokens.colors.lightBackground.s500,
                  height: 1,
                  thickness: 1,
                ),
                InvoiceReviewItemWidget(
                  icon: Icons.attach_money_outlined,
                  title: 'Valor',
                  description: invoiceViewModel.invoice.amount.value.toMoney(),
                  onTapChange: () {
                    Navigator.of(context).pushNamed(
                      AppRoutes.invoiceValue,
                      arguments: {'isEditing': true},
                    );
                  },
                ),
                Divider(
                  color: Tokens.colors.lightBackground.s500,
                  height: 1,
                  thickness: 1,
                ),
                InvoiceReviewItemWidget(
                  icon: Icons.calendar_month_outlined,
                  title: 'Data de emissão',
                  description: invoiceViewModel.invoice.expectedDate.value
                      .toFormattedString(DateFormatType.shortDisplay),
                  onTapChange: () {
                    Navigator.of(context).pushNamed(
                      AppRoutes.invoiceIssueDate,
                    );
                  },
                ),
                Divider(
                  color: Tokens.colors.lightBackground.s500,
                  height: 1,
                  thickness: 1,
                ),
                InvoiceReviewItemWidget(
                  icon: Icons.document_scanner_outlined,
                  title: 'Descrição do serviço',
                  description: invoiceViewModel.invoice.description.description,
                  onTapChange: () {
                    Navigator.of(context).pushNamed(
                      AppRoutes.invoiceDescription,
                      arguments: {
                        'isEditing': true,
                      },
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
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
                      onPressed: () => {
                        invoiceViewModel.createInvoiceCommand.execute(
                          timeout: const Duration(seconds: 10),
                        ),
                        Navigator.of(context).push(
                          context.createPageUpTransition(
                            LoadingScreen(
                              listenable: invoiceViewModel.createInvoiceCommand,
                              command: invoiceViewModel.createInvoiceCommand,
                              onCallback: () => handleEmissionSuccess(context),
                              onErrorTitle: 'Erro na emissão',
                              onErrorDescription:
                                  'Não conseguimos fazer a emissão da nota fiscal, entre em contato com atendimento para resolvermos.',
                              onSuccessTitle:
                                  'Nota fiscal solicitada com sucesso!',
                              onSuccessDescription:
                                  'Sua solicitação de emissão de nota fiscal foi feita com sucesso.',
                            ),
                          ),
                        )
                      },
                    ),
                    SizedBox(height: Tokens.spacing.s12),
                    ButtonWidget(
                      isFill: false,
                      text: 'Emitir em outro momento',
                      onPressed: () {
                        Navigator.of(context).popUntil((route) =>
                            route.settings.name == AppRoutes.invoice);
                      },
                    )
                  ],
                ));
          },
        ),
      ),
    );
  }

  void handleEmissionSuccess(BuildContext context) {
    Navigator.of(context).popUntil((route) {
      final match = route.settings.name == AppRoutes.invoice;
      if (!match) return false;

      Future.microtask(() {
        context.read<InvoiceViewModel>().getMostRecentCommand.execute();
      });

      Future.microtask(() {
        context.read<InvoiceViewModel>().pagingController.refresh();
      });

      return match;
    });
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
