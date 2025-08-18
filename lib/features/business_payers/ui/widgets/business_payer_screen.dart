import 'package:flutter/material.dart';
import '../../../../design-system/tokens.dart';
import '../../../../support/components/default_new_scaffold.dart';
import '../../../personal_payers/ui/widgets/business_payer_tab.dart';
import 'business_payer_tab.dart';
import 'business_payer_tab_widget.dart';

class BusinessPayerScreen extends StatefulWidget {
  const BusinessPayerScreen({super.key});

  @override
  State<BusinessPayerScreen> createState() => _BusinessPayerScreenState();
}

class _BusinessPayerScreenState extends State<BusinessPayerScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  late int selectedIndex = 0;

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
                          child: BusinessPayerTabWidget(
                            tabController: _tabController,
                          ),
                        );
                      }),
                ],
              ),
            ),
            SizedBox(height: Tokens.spacing.s32),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: const [
                  BusinessPayerTab(),
                  PersonalPayerTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
