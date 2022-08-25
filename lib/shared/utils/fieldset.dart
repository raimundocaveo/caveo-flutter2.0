import 'package:flutter/material.dart';

import '../../support/styles/application_typography.dart';

class FieldSet extends StatelessWidget {
  final Widget child;
  final String label;

  const FieldSet({Key key, this.label, this.child}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        children: [
          Container(
            child: Align(
              alignment: Alignment.topLeft,
              child: Text(
                label,
                textAlign: TextAlign.left,
                style: ApplicationTypography.titleLogin,
              ),
            ),
          ),
          const SizedBox(height: 15),
          child,
        ],
      ),
    );
  }
}
