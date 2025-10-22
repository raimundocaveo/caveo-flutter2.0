import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../design-system/tokens.dart';
import '../../../../support/components/default_new_scaffold.dart';
import '../../../design-system/ui/button.dart';
import '../../../support/utils/accounting_app_routes.dart';
import '../../business_payers/ui/widgets/business_payer_tab.dart';
import '../../invoice/ui/viewmodel/invoice_form_viewmodel.dart';
import '../../natural_person_payers/ui/widgets/personal_payer_tab.dart';
import 'payer_tab_widget.dart';

class PayerScreen extends StatefulWidget {
  const PayerScreen({super.key});

  @override
  State<PayerScreen> createState() => _PayerScreenState();
}

class _PayerScreenState extends State<PayerScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: 2, vsync: this)
      ..addListener(() {
        if (mounted) setState(() {});
      });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isPJ = _tabController.index == 0;
    final formViewModel = context.watch<InvoiceFormViewModel>();

    return DefaultNewScaffold(
      iconGoBack: formViewModel.formMode == FormMode.edit
          ? Icons.close
          : Icons.arrow_back,
      title: 'Lista de clientes',
      bottomNavigationBar: SafeArea(
        minimum: EdgeInsets.all(Tokens.spacing.s20),
        child: Container(
          decoration: BoxDecoration(
            color: Tokens.colors.lightBackground.s500,
            borderRadius: BorderRadius.circular(Tokens.spacing.s16),
          ),
          child: ButtonWidget(
            onPressed: () {
              if (isPJ) {
                Navigator.of(context).pushNamed(
                  AccountingAppRoutes.businessPayer,
                );
              } else {
                Navigator.of(context).pushNamed(
                  AccountingAppRoutes.naturalPersonPayerData,
                );
              }
            },
            text: 'Cadastrar novo cliente ${isPJ ? 'PJ' : 'PF'}',
          ),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () async => Future.value(),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Selecione um cliente',
                    style: Tokens.typography.heading02Medium,
                  ),
                  SizedBox(height: Tokens.spacing.s20),
                  AnimatedBuilder(
                    animation: _tabController.animation!,
                    builder: (context, snapshot) {
                      return Container(
                        decoration: BoxDecoration(
                          color: Tokens.colors.lightBackground.s500,
                          borderRadius: BorderRadius.circular(
                            Tokens.spacing.s16,
                          ),
                        ),
                        child: PayerTabWidget(
                          tabController: _tabController,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: Tokens.spacing.s16),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: const [
                  BusinessPayerTab(),
                  NaturalPersonPayerTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
