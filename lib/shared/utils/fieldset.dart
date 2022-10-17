import 'package:flutter/material.dart';

import '../../support/styles/application_typography.dart';

class FieldSet extends StatelessWidget {
  final Widget child;
  final String? label;

  const FieldSet({super.key, this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: Text(
              label ?? 'label',
              textAlign: TextAlign.left,
              style: ApplicationTypography.titleLogin,
            ),
          ),
          const SizedBox(height: 15),
          child,
        ],
      ),
    );
  }
}
