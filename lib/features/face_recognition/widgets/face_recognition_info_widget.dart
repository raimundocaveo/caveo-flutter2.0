import 'package:flutter/material.dart';

import '../../../design-system/tokens.dart';

class FaceRecognitionInfo extends StatelessWidget {
  const FaceRecognitionInfo({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Tokens.colors.darkBackground.s500,
        borderRadius: BorderRadius.circular(20),
      ),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.4,
        width: double.infinity,
        child: Center(
          child: Icon(
            Icons.face,
            size: 160,
            color: Tokens.colors.neutral.s50,
          ),
        ),
      ),
    );
  }
}
