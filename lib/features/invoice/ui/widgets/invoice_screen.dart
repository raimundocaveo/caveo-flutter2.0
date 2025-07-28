import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../design-system/tokens.dart';
import '../../../../support/components/default_new_scaffold.dart';
import '../viewmodel/invoice_viewmodel.dart';
import 'invoice_container_widget.dart';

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
    _viewModel.getMostRecentCommand.execute(
      timeout: const Duration(seconds: 5),
    );
  }

  void _listenable() {
    if (_viewModel.getMostRecentCommand.isFailure) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Erro ao carregar a nota fiscal')),
      );
    }
  }

  @override
  void dispose() {
    _viewModel.getMostRecentCommand.removeListener(_listenable);
    _viewModel.getMostRecentCommand.reset();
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
                    return SliverSkeletonizer(
                      ignoreContainers: true,
                      enabled: _viewModel.getMostRecentCommand.isRunning,
                      child: SliverToBoxAdapter(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: handleMostRecentInvoice,
                        ),
                      ),
                    );
                  })
            ],
          ),
        ));
  }

  List<Widget> get handleMostRecentInvoice {
    return [
      Text(
        'Nota Fiscal mais recente',
        style: Tokens.typography.paragraph01Medium.copyWith(
          color: Tokens.colors.neutral.s500,
        ),
      ),
      SizedBox(height: Tokens.spacing.s12),
      if (_viewModel.mostRecentInvoice != null)
        InvoiceContainerWidget(
          issueAt: _viewModel.mostRecentInvoice!.issueDate.issueDate,
          enterpriseName: _viewModel.mostRecentInvoice!.enterpriseId,
        )
      else
        const Text(
          'Nenhuma nota fiscal encontrada',
          style: TextStyle(
            color: Colors.grey,
            fontSize: 16,
          ),
        ),
    ];
  }
}
