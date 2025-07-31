import 'package:flutter/material.dart';
import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/button.dart';
import '../../../../design-system/ui/text_input/outline_text_input.dart';
import '../../../../design-system/ui/text_input/text_input.dart';
import '../../../../support/components/default_new_scaffold.dart';

class EnterprisePayerScreen extends StatefulWidget {
  const EnterprisePayerScreen({super.key});

  @override
  State<EnterprisePayerScreen> createState() => _EnterprisePayerScreenState();
}

class _EnterprisePayerScreenState extends State<EnterprisePayerScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultNewScaffold(
      title: 'Lista de clientes',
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
                    'Selecione o cliente',
                    style: Tokens.typography.caption01Medium,
                  ),
                  SizedBox(height: Tokens.spacing.s20),
                  TabBar(
                    controller: _tabController,
                    tabs: const [
                      Tab(text: 'Clientes'),
                      Tab(text: 'Fornecedores'),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: const [
                  Center(child: Text('Lista de Clientes')),
                  Center(child: Text('Lista de Fornecedores')),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
