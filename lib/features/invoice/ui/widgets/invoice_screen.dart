import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../design-system/tokens.dart';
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
  late InvoiceViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = Provider.of<InvoiceViewModel>(context, listen: false);
    _viewModel.getMostRecentCommand.addListener(_listenable);
    _viewModel.getInvoiceListCommand.addListener(_listenableInvoiceList);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _viewModel.getMostRecentCommand.execute(
        timeout: const Duration(seconds: 5),
      );
      _viewModel.getInvoiceListCommand.execute(
        timeout: const Duration(seconds: 5),
      );
    });
  }

  void _listenable() {
    if (_viewModel.getMostRecentCommand.isFailure) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Erro ao carregar a nota fiscal')),
      );
    }
  }

  void _listenableInvoiceList() {
    if (_viewModel.getInvoiceListCommand.isFailure) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Erro ao carregar a lista de notas fiscais'),
        ),
      );
    }
  }

  @override
  void dispose() {
    _viewModel.getMostRecentCommand.removeListener(_listenable);
    _viewModel.getInvoiceListCommand.removeListener(_listenableInvoiceList);
    _viewModel.getMostRecentCommand.reset();
    _viewModel.getInvoiceListCommand.reset();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultNewScaffold(
      title: 'Notas Fiscais',
      body: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: Tokens.spacing.s20, vertical: Tokens.spacing.s32),
        child: CustomScrollView(
          slivers: [
            AnimatedBuilder(
              animation: _viewModel.getMostRecentCommand,
              builder: (context, snapshot) {
                return SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Skeletonizer(
                        enabled: _viewModel.getMostRecentCommand.isRunning,
                        ignoreContainers: true,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Nota Fiscal mais recente',
                              style:
                                  Tokens.typography.paragraph01Medium.copyWith(
                                color: Tokens.colors.neutral.s500,
                              ),
                            ),
                            SizedBox(height: Tokens.spacing.s12),
                            ...handleMostRecentInvoice
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            SliverToBoxAdapter(
              child: SizedBox(height: Tokens.spacing.s32),
            ),
            AnimatedBuilder(
              animation: _viewModel.getInvoiceListCommand,
              builder: (context, snapshot) {
                return SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Histórico de Notas Fiscais',
                        style: Tokens.typography.paragraph01Medium.copyWith(
                          color: Tokens.colors.neutral.s500,
                        ),
                      ),
                      InvoiceListWidget(viewModel: _viewModel)
                    ],
                  ),
                );
              },
            )
          ],
        ),
      ),
    );
  }

  List<Widget> get handleMostRecentInvoice {
    if (_viewModel.mostRecentInvoice != null) {
      return [
        InvoiceContainerWidget(
          issueAt: _viewModel.mostRecentInvoice!.issueDate,
          enterpriseName: _viewModel.mostRecentInvoice!.enterpriseId,
        )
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
