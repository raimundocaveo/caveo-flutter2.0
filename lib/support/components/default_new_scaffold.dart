import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../styles/application_colors.dart';
import '../styles/application_typography.dart';
import '../utils/constants.dart';
import 'custom_painter/rounded_bottom_path.dart';

class DefaultNewScaffold extends StatelessWidget {
  final String title;
  final Widget body;
  final List<Widget>? actions;
  final Widget? floatingActionButton;
  final FloatingActionButtonLocation? floatingActionButtonLocation;

  const DefaultNewScaffold({
    super.key,
    this.actions,
    this.floatingActionButton,
    this.floatingActionButtonLocation,
    required this.title,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: actions,
        toolbarHeight: 90,
        automaticallyImplyLeading: false,
        flexibleSpace: ClipPath(
          clipper: RoundedBottomPath(curve: 20),
          child: Container(
            color: ApplicationColors.blueHight,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 30),
                Stack(
                  children: [
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Padding(
                        padding: EdgeInsets.only(left: 16),
                        child: BackButtonIcon(),
                      ),
                    ),
                    Center(
                      child: Text(
                        title,
                        style: ApplicationTypography.poppinsMedium(16, ApplicationColors.white),
                      ),
                    ),
                  ],
                ),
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
}

class BackButtonIcon extends StatelessWidget {
  const BackButtonIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pop(context),
      child: SvgPicture.asset(Constants.icAngleLeftPath),
    );
  }
}
