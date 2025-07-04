import 'package:flutter/material.dart';

import '../../../../../../design-system/tokens.dart';
import '../../../../../../support/placeholders/loading_placeholder.dart';

class DigitalCertificateScaffoldContentWidget extends StatelessWidget {
  final bool isLoading;
  final MediaQueryData mediaQuery;
  final List<Widget> children;
  final EdgeInsetsGeometry? contentPaddings;

  const DigitalCertificateScaffoldContentWidget({
    this.isLoading = false,
    required this.mediaQuery,
    required this.children,
    this.contentPaddings,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: ValueNotifier(isLoading),
      builder: (_, __, ___) {
        if (isLoading) {
          return SizedBox(
            height: mediaQuery.size.height * 0.5,
            child: const Center(child: LoadingPlaceholder()),
          );
        }

        return ListView(
          padding: contentPaddings ?? EdgeInsets.symmetric(
            horizontal: Tokens.spacing.s20,
          ),
          physics: const AlwaysScrollableScrollPhysics(),
          children: children,
        );
      },
    );
  }
}
