import 'package:flutter/material.dart';

import '../../../shared/components/previous_button.dart';
import '../../../support/components/custom_painter/rounded_bottom_path.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';

class InvoiceScaffold extends StatelessWidget {
  final Widget body;
  final String title;
  final Widget invoiceStatus;
  final Widget floatingActionButton;

  const InvoiceScaffold({
    super.key,
    required this.body,
    required this.title,
    required this.invoiceStatus,
    required this.floatingActionButton,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 0,
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.blueHight,
      ),
      body: Stack(
        alignment: Alignment.topCenter,
        children: [
          body,
          ClipPath(
            clipper: RoundedBottomPath(curve: 20),
            child: Container(
              height: 92,
              color: AppColors.blueHight,
              child: Stack(
                alignment: Alignment.centerRight,
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 8),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const PreviousButton(),
                            Text(
                              title,
                              style: AppFonts.golosTextMedium(16, AppColors.white),
                            ),
                            const SizedBox.square(dimension: 30)
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ],
              ),
            ),
          ),
          invoiceStatus
        ],
      ),
      floatingActionButton: floatingActionButton,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
