import 'package:flutter/widgets.dart';

class ErrorState extends StatelessWidget {
  const ErrorState({super.key});

  static ErrorState generic({Object? error}) {
    return const ErrorState();
  }

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('Ops! Ocorreu um erro'),
    );
  }
}
