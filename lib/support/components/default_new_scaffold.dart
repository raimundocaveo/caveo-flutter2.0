import 'package:flutter/material.dart';

import '../../shared/components/previous_button.dart';
import '../extensions/widget_extension.dart';
import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';
import '../styles/application_colors.dart';
import 'custom_painter/rounded_bottom_path.dart';

class DefaultNewScaffold extends StatelessWidget {
  final Object title;
  final String? subtitle;
  final Widget body;
  final double? curveAppBar;
  final double? toolbarHeight;
  final Widget? appBarButton;
  final List<Widget>? actions;
  final bool? extendBodyBehindAppBar;
  final Widget? floatingActionButton;
  final FloatingActionButtonLocation? floatingActionButtonLocation;
  final VoidCallback? onTap;
  final bool? autoResize;
  final Widget? goBackButton;
  final Widget? bottomSheet;

  const DefaultNewScaffold({
    super.key,
    this.actions,
    this.curveAppBar,
    this.appBarButton,
    this.toolbarHeight,
    this.extendBodyBehindAppBar,
    this.floatingActionButton,
    this.floatingActionButtonLocation,
    this.onTap,
    this.subtitle,
    this.autoResize,
    required this.title,
    required this.body,
    this.goBackButton,
      this.bottomSheet
  });

  @override
  Widget build(BuildContext context) {
    final canGoBack = Navigator.canPop(context);

    return Scaffold(
      resizeToAvoidBottomInset: autoResize ?? true,
      extendBodyBehindAppBar: extendBodyBehindAppBar ?? false,
      appBar: AppBar(
        backgroundColor: AppColors.transparent,
        toolbarHeight: toolbarHeight ?? 92,
        automaticallyImplyLeading: false,
        flexibleSpace: ClipPath(
          clipper: RoundedBottomPath(curve: curveAppBar ?? 20),
          child: Container(
            color: ApplicationColors.blueHight,
            child: Stack(
              alignment: Alignment.centerRight,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 32),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          canGoBack ? PreviousButton(onTap: onTap) : goBackButton ?? const SizedBox.square(dimension: 30),
                          Column(                        
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Container(
                                constraints: BoxConstraints(
                                maxWidth: MediaQuery.of(context).size.width * 0.78),
                                child: title is String ? Text(
                                  title as String,
                                  softWrap: true,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppFonts.golosTextMedium(16, AppColors.white),
                                ) : title as Widget,
                              ),
                              const SizedBox(height: 12).visibility(subtitle != null),
                              _subtitleWidget()
                            ],
                           ),
                          _actionWidget() ?? const SizedBox.square(dimension: 30)
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    appBarButton ?? const SizedBox.shrink()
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
      floatingActionButtonLocation: floatingActionButtonLocation ??
          FloatingActionButtonLocation.centerFloat,
      bottomSheet: bottomSheet ?? const SizedBox.shrink(),
    );
  }

  Widget _subtitleWidget() {
    final subtitleText = subtitle;
    if (subtitleText == null) return const SizedBox.shrink();

    return Text(
      subtitleText,
      style: AppFonts.golosTextMedium(12, AppColors.transparentWhite),
    );
  }

  Widget? _actionWidget() {
    final hasAction = actions?.isNotEmpty ?? false;

    if (hasAction) {
      return Padding(
        padding: const EdgeInsets.all(0),
        child: actions?.first ?? const SizedBox.shrink(),
      );
    }
  }
}
