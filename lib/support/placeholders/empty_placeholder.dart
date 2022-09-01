import 'package:flutter/material.dart';

import '../styles/application_typography.dart';
import '../utils/constants.dart';

class EmptyPlaceholder extends StatelessWidget {
  final String message;

  const EmptyPlaceholder({Key key, @required this.message}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(Constants.imgEmpytListPath),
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
