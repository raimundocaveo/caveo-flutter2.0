import 'package:flutter/material.dart';

import '../styles/application_colors.dart';

class DefaultTabBar extends StatelessWidget implements PreferredSizeWidget {
  final List<String> tabs;
  final TabController controller;

  const DefaultTabBar({
    super.key,
    required this.tabs,
    required this.controller,
  });

  List<Widget> get _tabs {
    return tabs.map((text) => Padding(padding: const EdgeInsets.all(8.0), child: Text(text))).toList();
  }

  @override
  Widget build(BuildContext context) {
    return TabBar(
      controller: controller,
      indicatorWeight: 4,
      indicatorColor: ApplicationColors.white,
      tabs: _tabs,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(40);
}
