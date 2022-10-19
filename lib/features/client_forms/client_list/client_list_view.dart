import 'package:flutter/material.dart';

abstract class ClientListViewModelProtocol with ChangeNotifier {}

class ClientListView extends StatelessWidget {
  const ClientListView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text('Client list'),
      ),
    );
  }
}
