import 'dart:ui';

import 'package:flutter/material.dart';

import '../../features/onboarding/form/form_view_controller.dart';
import 'flat_button.dart';

class SourceFileDialog extends StatelessWidget {
  final void Function(FileSource source) onTap;

  const SourceFileDialog({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
      child: AlertDialog(
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            FlatButton(
              label: 'Câmera',
              onTap: () => onTap(FileSource.camera),
            ),
            const SizedBox(height: 16),
            FlatButton(
              label: 'Galeria',
              onTap: () => onTap(FileSource.gallery),
            ),
            const SizedBox(height: 16),
            FlatButton(
              label: 'Documentos',
              onTap: () => onTap(FileSource.documents),
            ),
          ],
        ),
      ),
    );
  }
}
