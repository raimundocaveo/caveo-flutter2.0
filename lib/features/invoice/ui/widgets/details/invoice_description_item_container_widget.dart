import 'package:flutter/material.dart';
import '../../../../../design-system/tokens.dart';

class InvoiceDescriptionItemContainerWidget extends StatefulWidget {
  final String subtitle;
  final Widget? child;
  final Widget? expandedContent;

  const InvoiceDescriptionItemContainerWidget({
    super.key,
    required this.subtitle,
    this.child,
    this.expandedContent,
  });

  @override
  State<InvoiceDescriptionItemContainerWidget> createState() =>
      _InvoiceDescriptionItemContainerWidgetState();
}

class _InvoiceDescriptionItemContainerWidgetState
    extends State<InvoiceDescriptionItemContainerWidget> {
  bool expanded = false;

  Widget renderChild() {
    if (widget.child == null) {
      return TextButton(
        style: TextButton.styleFrom(
          padding: EdgeInsets.zero,
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          alignment: Alignment.centerRight,
        ),
        onPressed: () => setState(() => expanded = !expanded),
        child: Icon(
          expanded ? Icons.expand_less : Icons.expand_more,
          color: Tokens.colors.darkBackground.s500,
        ),
      );
    }

    return widget.child!;
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(Tokens.spacing.s8),
      enableFeedback: widget.expandedContent != null,
      highlightColor: widget.expandedContent != null
          ? Tokens.colors.lightBackground.s400
          : Colors.transparent,
      splashColor: widget.expandedContent != null
          ? Tokens.colors.lightBackground.s400
          : Colors.transparent,
      onTap: () => widget.expandedContent != null
          ? setState(() => expanded = !expanded)
          : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.subtitle,
                style: Tokens.typography.paragraph01Regular.copyWith(
                  color: Tokens.colors.darkBackground.s500,
                ),
              ),
              SizedBox(width: Tokens.spacing.s8),
              renderChild()
            ],
          ),
          if (widget.expandedContent != null) ...[
            AnimatedCrossFade(
              firstChild: const SizedBox.shrink(),
              secondChild: Padding(
                padding: EdgeInsets.only(top: Tokens.spacing.s8),
                child: widget.expandedContent,
              ),
              crossFadeState: expanded
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              duration: const Duration(milliseconds: 200),
            ),
          ],
        ],
      ),
    );
  }
}
