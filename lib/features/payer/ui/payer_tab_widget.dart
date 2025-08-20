import 'package:flutter/material.dart';

import '../../../design-system/tokens.dart';
import '../../business_payers/ui/widgets/tab_button_widget.dart';

class PayerTabWidget extends StatelessWidget {
  const PayerTabWidget({
    super.key,
    required TabController tabController,
  }) : _tabController = tabController;

  final TabController _tabController;

  @override
  Widget build(BuildContext context) {
    return TabBar(
      controller: _tabController,
      automaticIndicatorColorAdjustment: false,
      labelColor: Tokens.colors.neutralLight.s500,
      labelStyle: Tokens.typography.paragraph01Medium,
      indicatorColor: Colors.transparent,
      enableFeedback: false,
      splashBorderRadius: BorderRadius.circular(
        Tokens.spacing.s16,
      ),
      tabs: [
        Tab(
          child: TabButtonWidget(
            icon: Icons.business,
            label: 'Cliente PJ',
            isSelected: _tabController.index == 0,
          ),
        ),
        Tab(
          child: TabButtonWidget(
            icon: Icons.person_outline,
            label: 'Cliente PF',
            isSelected: _tabController.index == 1,
          ),
        ),
      ],
    );
  }
}
