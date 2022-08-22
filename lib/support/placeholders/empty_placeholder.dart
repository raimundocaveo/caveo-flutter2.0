import 'package:flutter/material.dart';

import '../styles/application_typography.dart';
import '../utils/localize.dart';

class EmptyPlaceholder extends StatelessWidget {
  final String message;

  const EmptyPlaceholder({Key key, @required this.message}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('assets/servico-empty.png'),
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
