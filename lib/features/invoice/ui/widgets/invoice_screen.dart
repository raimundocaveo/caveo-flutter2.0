import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/button.dart';
import '../../../../support/components/default_new_scaffold.dart';
import '../viewmodel/invoice_viewmodel.dart';
import 'invoice_container_widget.dart';
import 'invoice_list_widget.dart';

class InvoiceScreen extends StatefulWidget {
  const InvoiceScreen({super.key});

  @override
  State<InvoiceScreen> createState() => _InvoiceScreenState();
}

class _InvoiceScreenState extends State<InvoiceScreen> {
  late final InvoiceViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = Provider.of<InvoiceViewModel>(context, listen: false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _viewModel.getMostRecentCommand
          .execute(timeout: const Duration(seconds: 5));
    });
  }

  @override
  void dispose() {
    _viewModel.getMostRecentCommand.reset();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultNewScaffold(
      title: 'Notas Fiscais',
      body: RefreshIndicator(
        onRefresh: () async {
          _viewModel.pagingController.refresh();
          await _viewModel.getMostRecentCommand.execute();
        },
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: EdgeInsets.symmetric(
                horizontal: Tokens.spacing.s20,
              ),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  AnimatedBuilder(
                    animation: _viewModel.getMostRecentCommand,
                    builder: (_, __) => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Nota Fiscal mais recente',
                          style: Tokens.typography.paragraph01Medium.copyWith(
                            color: Tokens.colors.neutral.s500,
                          ),
                        ),
                        SizedBox(height: Tokens.spacing.s12),
                        ..._buildMostRecentInvoice(),
                        SizedBox(height: Tokens.spacing.s32),
                        Text(
                          'Histórico de Notas Fiscais',
                          style: Tokens.typography.paragraph01Medium.copyWith(
                            color: Tokens.colors.neutral.s500,
                          ),
                        ),
                        SizedBox(height: Tokens.spacing.s12),
                      ],
                    ),
                  ),
                ]),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: MediaQuery.of(context).size.height * 0.7,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: Tokens.spacing.s20,
                  ),
                  child: InvoiceListWidget(viewModel: _viewModel),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(
          bottom: Tokens.spacing.s32,
          left: Tokens.spacing.s20,
          right: Tokens.spacing.s20,
          top: Tokens.spacing.s32,
        ),
        child: ButtonWidget(
          onPressed: () {},
          text: 'Criar Nota Fiscal',
        ),
      ),
    );
  }

  List<Widget> _buildMostRecentInvoice() {
    final invoice = _viewModel.mostRecentInvoice;
    if (invoice != null) {
      return [
        InvoiceContainerWidget(
          issueAt: invoice.issueDate,
          enterpriseName: invoice.enterpriseId,
        ),
      ];
    }
    return [
      Text(
        'Nenhuma nota fiscal encontrada',
        style: Tokens.typography.paragraph01Regular.copyWith(
          color: Tokens.colors.neutral.s500,
        ),
      ),
    ];
  }
}
