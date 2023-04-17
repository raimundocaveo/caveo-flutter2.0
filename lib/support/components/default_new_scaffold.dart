import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../styles/application_colors.dart';
import '../styles/application_typography.dart';
import '../utils/constants.dart';
import 'custom_painter/rounded_bottom_path.dart';

class DefaultNewScaffold extends StatelessWidget {
  final String title;
  final Widget body;
  final double? toolbarHeight;
  final Widget? appBarButton;
  final List<Widget>? actions;
  final Widget? floatingActionButton;
  final FloatingActionButtonLocation? floatingActionButtonLocation;

  const DefaultNewScaffold({
    super.key,
    this.actions,
    this.appBarButton,
    this.toolbarHeight,
    this.floatingActionButton,
    this.floatingActionButtonLocation,
    required this.title,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: toolbarHeight ?? 90,
        automaticallyImplyLeading: false,
        flexibleSpace: ClipPath(
          clipper: RoundedBottomPath(curve: 20),
          child: Container(
            color: ApplicationColors.blueHight,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const BackButtonNewIcon(),
                      Text(
                        title,
                        style: ApplicationTypography.poppinsMedium(16, ApplicationColors.white),
                      ),
                      SizedBox.square(
                        dimension: 30,
                        child: _actionWidget(),
                      )
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                appBarButton ?? const SizedBox.shrink()
              ],
            ),
          ),
        ),
      ),
      body: body,
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: floatingActionButton,
      ),
      floatingActionButtonLocation: floatingActionButtonLocation ?? FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget? _actionWidget() {
    final hasAction = actions?.isNotEmpty ?? false;

    if (hasAction) return actions?.first ?? const SizedBox.shrink();
  }
}

class BackButtonNewIcon extends StatelessWidget {
  const BackButtonNewIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pop(context),
      child: SvgPicture.asset(Constants.icAngleLeftPath),
    );
  }
}
