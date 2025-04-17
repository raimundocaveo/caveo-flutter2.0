import 'package:flutter/material.dart';

class FaceReconcognitionScreen extends StatefulWidget {
  const FaceReconcognitionScreen({super.key});

  @override
  State<FaceReconcognitionScreen> createState() =>
      _FaceReconcognitionScreenState();
}

class _FaceReconcognitionScreenState extends State<FaceReconcognitionScreen> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text('Face Reconciliation Screen'),
      ),
    );
  }
}
