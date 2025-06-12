import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';
import '../../../../support/utils/constants.dart';
import '../../../../support/utils/svg_viewer.dart';
import 'home_action_button_widget.dart';

class HomeActionData {
  final String label;
  final String iconAssetPath;
  final VoidCallback onPressed;
  final bool isVisible;

  HomeActionData({
    required this.label,
    required this.iconAssetPath,
    required this.onPressed,
    this.isVisible = true,
  });
}

class HomeActionSection extends StatelessWidget {
  final String title;
  final List<HomeActionData>? actions;
  final Widget? child;

  const HomeActionSection({
    super.key,
    required this.title,
    this.actions,
    this.child,
  });

  List<Widget> _buildBody() {
    if (actions == null || actions!.isEmpty) {
      return <Widget>[];
    }

    return actions!
        .where((action) => action.isVisible)
        .map(
          (action) => HomeActionButton(
            label: action.label,
            iconAssetPath: action.iconAssetPath,
            onPressed: action.onPressed,
          ),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: Tokens.spacing.s20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: Tokens.spacing.s32),
          const SvgViewer(
            assetPath: Constants.caveoAccent,
            width: 20,
            height: 7,
          ),
          SizedBox(height: Tokens.spacing.s8),
          Text(
            title,
            style: Tokens.typography.heading02Medium.copyWith(
              color: Tokens.colors.neutralDark.s500,
            ),
          ),
          SizedBox(height: Tokens.spacing.s20),
          child == null
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: _buildBody(),
                )
              : child!,
          SizedBox(height: Tokens.spacing.s32),
        ],
      ),
    );
  }
}
