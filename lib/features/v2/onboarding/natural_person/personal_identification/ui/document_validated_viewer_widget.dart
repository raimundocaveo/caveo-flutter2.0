import 'package:flutter/material.dart';

import '../../../../../../design-system/tokens.dart';
import 'document_image_viewer.dart';

class DocumentValidatedViewerWidget extends StatelessWidget {
  final String? front;
  final String? back;
  final String title;
  final String description;
  final bool isSuccess;

  const DocumentValidatedViewerWidget({
    super.key,
    required this.front,
    this.back,
    required this.title,
    required this.description,
    this.isSuccess = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: Tokens.spacing.s24,
        ),
        Column(
          children: [
            front == null
                ? const SizedBox.shrink()
                : AspectRatio(
                    aspectRatio: 16 / 9,
                    child: DocumentImageViewer(
                      base64: front!,
                    ),
                  ),
            SizedBox(height: Tokens.spacing.s4),
            back == null
                ? const SizedBox.shrink()
                : AspectRatio(
                    aspectRatio: 16 / 9,
                    child: DocumentImageViewer(
                      base64: back!,
                    ),
                  ),
          ],
        ),
        SizedBox(height: Tokens.spacing.s24),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(width: Tokens.spacing.s8),
            Text(
              title,
              style: Tokens.typography.heading01Bold.copyWith(
                color: Tokens.colors.neutralDark.s500,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        SizedBox(height: Tokens.spacing.s8),
        Text(
          description,
          style: Tokens.typography.paragraph01Regular.copyWith(
            color: Tokens.colors.neutralDark.s500,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: Tokens.spacing.s24),
        // Icon(
        //   isSuccess ? Icons.check_circle : Icons.cancel,
        //   color:
        //       isSuccess ? Tokens.colors.success.s500 : Tokens.colors.error.s500,
        //   size: Tokens.spacing.s56,
        // ),
      ],
    );
  }
}
