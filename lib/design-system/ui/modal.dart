import 'package:flutter/material.dart';

import '../tokens.dart';

void showModal({
  required BuildContext context,
  required Widget body,
}) {
  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    backgroundColor: Colors.white,
    isScrollControlled: true,
    builder: (context) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(28, 16, 28, 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                decoration: BoxDecoration(
                  color: Tokens.colors.neutral.s300,
                  borderRadius: BorderRadius.all(
                    Radius.circular(Tokens.borderRadius.r20),
                  ),
                ),
                height: Tokens.spacing.s4,
                width: Tokens.spacing.s56,
              ),
            ),
            SizedBox(height: Tokens.spacing.s16),
            body,
          ],
        ),
      );
    },
  );
}
