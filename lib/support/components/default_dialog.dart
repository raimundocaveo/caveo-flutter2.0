import 'package:flutter/material.dart';

import '../styles/application_colors.dart';
import '../styles/application_typography.dart';

class DefaultDialog extends StatelessWidget {
  final String content;
  final String headTitle;

  const DefaultDialog({
    Key key,
    @required this.content,
    @required this.headTitle,
  }) : super(key: key);

  Widget get _contentDialog {
    if (content == null) return Container();

    return Text(
      content,
      textAlign: TextAlign.left,
      style: ApplicationTypography.poppinsRegularDarkGray(16),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Dialog(
          insetPadding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        headTitle,
                        style: ApplicationTypography.poppinsMediumDarkGray(18),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      splashRadius: 24,
                      padding: EdgeInsets.zero,
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                      constraints: const BoxConstraints.expand(height: 24, width: 24),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Divider(height: 0, color: ApplicationColors.lightGray01),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 16),
                    _contentDialog,
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
