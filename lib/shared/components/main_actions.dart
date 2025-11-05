import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../support/styles/app_colors.dart';
import '../../support/styles/app_fonts.dart';
import '../../support/styles/application_colors.dart';
import '../../support/styles/decorations/box_decorations.dart';

class ActionMenu {
  final String? label;
  final IconData? icon;
  final Function? callback;

  ActionMenu({this.label, this.icon, this.callback});
}

class MainActions extends StatelessWidget {
  final List<ActionMenu>? itens;

  const MainActions({super.key, this.itens});

  @override
  Widget build(BuildContext context) {
    final listSize = itens!.length * 50.0;
    final containerSize = 175 + listSize;
    return Container(
      decoration: BoxDecorationApp.containerTopRounded,
      height: containerSize,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Text(
              'O que você deseja cadastrar?',
              style: AppFonts.golosTextSemiBold(18, AppColors.darkGrey),
            ),
          ),
          _buildMenu(context),
          const SizedBox(
            height: 5,
          ),
          Center(
            child: FloatingActionButton(
              elevation: 0,
              backgroundColor: ApplicationColors.baseBlue01,
              onPressed: () {
                context.pop();
              },
              child: const Icon(
                Icons.close,
                color: ApplicationColors.greenMainButton02,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenu(BuildContext context) {
    return Column(
      children: itens!.map((action) => _buildMenuItem(context, action)).toList(),
    );
  }

  Widget _buildMenuItem(BuildContext context, ActionMenu action) {
    return TextButton(
      style: TextButton.styleFrom(foregroundColor: Theme.of(context).primaryColor),
      onPressed: () async {
        final callback = action.callback ?? (v) => v;
        await callback();
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              action.label!,
              style: AppFonts.golosTextRegular(16, AppColors.darkGrey),
            ),
            const SizedBox(
              width: 16,
            ),
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: ApplicationColors.backgroundAppBarDefault,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Icon(
                  action.icon,
                  color: ApplicationColors.baseBlue02,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
