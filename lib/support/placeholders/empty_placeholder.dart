import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../styles/application_typography.dart';
import '../utils/constants.dart';

class EmptyPlaceholder extends StatelessWidget {
  final String message;
  final bool subscription;

  const EmptyPlaceholder({Key key, @required this.message, this.subscription}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          subscription == true ? SvgPicture.asset(Constants.subscriptionPath) : Image.asset(Constants.imgEmpytListPath),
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
