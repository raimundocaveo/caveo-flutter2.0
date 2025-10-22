import 'package:flutter/material.dart';

class FaceRecognitionScaffoldWidget extends StatelessWidget {
  const FaceRecognitionScaffoldWidget({
    super.key,
    required this.title,
    required this.body,
    required this.bottomNavigation,
  });

  final Widget title;
  final Widget body;
  final Widget bottomNavigation;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      persistentFooterAlignment: AlignmentDirectional.bottomCenter,
      bottomNavigationBar: bottomNavigation,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SafeArea(
        minimum: const EdgeInsets.symmetric(horizontal: 16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              title,
              const SizedBox(height: 32),
              body,
            ],
          ),
        ),
      ),
    );
  }
}
