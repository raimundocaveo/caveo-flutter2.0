import 'package:flutter/material.dart';

import '../styles/application_colors.dart';
import '../styles/application_typography.dart';

class RowBottom extends StatelessWidget {
  final String leading;
  final String trailing;
  final String valueTrailing;
  final String valueLeading;
  final bool isLoading;

  const RowBottom({
    super.key,
    required this.leading,
    required this.trailing,
    required this.valueTrailing,
    required this.valueLeading,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            isLoading
                ? Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(4)),
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.topRight,
                        colors: [const Color(0xffF8F8F8).withOpacity(0.4), const Color(0xffF8F8F8).withOpacity(0.7)],
                      ),
                    ),
                    height: 22,
                    width: 60,
                  )
                : Text(
                    trailing,
                    style: ApplicationTypography.segoeBold(14, ApplicationColors.white),
                  ),
            const SizedBox(height: 12),
            isLoading
                ? Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(4)),
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.topRight,
                        colors: [const Color(0xffF8F8F8).withOpacity(0.4), const Color(0xffF8F8F8).withOpacity(0.7)],
                      ),
                    ),
                    height: 22,
                    width: 100,
                  )
                : Text(
                    valueTrailing,
                    style: ApplicationTypography.segoeBold(20, ApplicationColors.green),
                  ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            isLoading
                ? Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(4)),
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.topRight,
                        colors: [const Color(0xffF8F8F8).withOpacity(0.4), const Color(0xffF8F8F8).withOpacity(0.7)],
                      ),
                    ),
                    height: 22,
                    width: 60,
                  )
                : Text(leading, style: ApplicationTypography.segoeBold(14, ApplicationColors.white)),
            const SizedBox(height: 12),
            isLoading
                ? Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(4)),
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.topRight,
                        colors: [const Color(0xffF8F8F8).withOpacity(0.4), const Color(0xffF8F8F8).withOpacity(0.7)],
                      ),
                    ),
                    height: 22,
                    width: 100,
                  )
                : Text(valueLeading, style: ApplicationTypography.segoeBold(20, ApplicationColors.green)),
          ],
        )
      ],
    );
  }
}
