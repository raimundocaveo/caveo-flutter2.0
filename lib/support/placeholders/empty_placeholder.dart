import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../styles/application_typography.dart';
import '../utils/constants.dart';

class EmptyPlaceholder extends StatelessWidget {
  final String message;
  final bool isSubscription;

  const EmptyPlaceholder({Key key, @required this.message, this.isSubscription = false}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          isSubscription ? SvgPicture.asset(Constants.subscriptionPath) : Image.asset(Constants.imgEmptyListPath),
          const SizedBox(height: 24),
          Text(
            message,
            textAlign: TextAlign.center,
            style: ApplicationTypography.label6sp,
          ),
        ],
      ),
    );
  }
}
