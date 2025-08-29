import 'package:flutter/material.dart';

import '../../tokens.dart';

class TrayWidget extends StatefulWidget {
  final double minHeight;
  final double? maxHeight;
  final List<Widget> children;

  const TrayWidget({
    super.key,
    this.minHeight = 0.4,
    this.maxHeight,
    required this.children,
  });

  @override
  State<TrayWidget> createState() => _TrayWidgetState();
}

class _TrayWidgetState extends State<TrayWidget> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight: MediaQuery.of(context).size.height * widget.minHeight,
          // Set maxHeight to the greater of content's min size or the provided maxHeight
          maxHeight: widget.maxHeight != null
              ? MediaQuery.of(context).size.height * widget.maxHeight!
              : double.infinity,
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.minHeight,
                  // Ensure maxHeight is at least as big as the content
                  maxHeight: constraints.maxHeight,
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: Tokens.colors.neutralLight.s50,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(Tokens.spacing.s16),
                      topRight: Radius.circular(Tokens.spacing.s16),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.07),
                        blurRadius: 15,
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: Tokens.spacing.s20,
                      right: Tokens.spacing.s20,
                      bottom: MediaQuery.of(context).viewInsets.bottom +
                          Tokens.spacing.s20,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Center(
                          child: Icon(
                            Icons.horizontal_rule_rounded,
                            color: Tokens.colors.lightBackground.s600,
                            size: 55,
                          ),
                        ),
                        ...widget.children,
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
