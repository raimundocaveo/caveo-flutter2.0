import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../../../../design-system/tokens.dart';
import '../../../../ui/onboarding_header_widget.dart';

class LegalResumeEditScaffoldWidget extends StatefulWidget {
  final Widget body;
  final String title;
  final Widget? footer;
  final String? description;
  final Function()? onPressed;

  const LegalResumeEditScaffoldWidget({
    super.key,
    required this.body,
    required this.title,
    this.footer,
    this.description,
    this.onPressed,
  });

  @override
  State<LegalResumeEditScaffoldWidget> createState() =>
      _LegalResumeEditScaffoldWidgetState();
}

class _LegalResumeEditScaffoldWidgetState
    extends State<LegalResumeEditScaffoldWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: OnboardingHeaderWidget(
        leading: IconButton(
          iconSize: 32,
          onPressed: widget.onPressed ?? () => context.pop(),
          icon: Icon(
            Icons.close,
            color: Tokens.colors.brand.s800,
          ),
        ),
      ),
      body: SafeArea(
        minimum: const EdgeInsets.only(
          left: 16,
          right: 16,
          bottom: 16,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.title,
              style: Tokens.typography.heading01Bold.copyWith(
                color: Tokens.colors.neutral.s900,
              ),
            ),
            SizedBox(
              height: Tokens.spacing.s8,
            ),
            widget.description != null
                ? Column(
                    children: [
                      Text(
                        widget.description!,
                        style: Tokens.typography.paragraph01Regular.copyWith(
                          color: Tokens.colors.neutral.s500,
                        ),
                      ),
                      SizedBox(
                        height: Tokens.spacing.s16,
                      ),
                    ],
                  )
                : const SizedBox.shrink(),
            Expanded(
              child: SingleChildScrollView(
                child: widget.body,
              ),
            ),
            widget.footer ?? const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
