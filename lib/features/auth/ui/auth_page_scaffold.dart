import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AuthPageScaffold extends StatelessWidget {
  final Widget body;
  final Widget? footer;
  final Widget? floatingActionButton;
  final bool resizeToAvoidBottomInset;
  final void Function()? onBack;

  const AuthPageScaffold({
    super.key,
    required this.body,
    this.footer,
    this.floatingActionButton,
    this.resizeToAvoidBottomInset = false,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        floatingActionButton: floatingActionButton,
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: onBack ?? () => context.pop(),
          ),
        ),
        body: SafeArea(
          maintainBottomViewPadding: true,
          minimum: const EdgeInsets.only(bottom: 48, left: 16, right: 16),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                reverse: true,
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                  ),
                  child: IntrinsicHeight(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: body),
                        const SizedBox(height: 32),
                        if (footer != null)
                          SizedBox(
                            width: double.infinity,
                            child: footer!,
                          ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ));
  }
}
