import 'package:flutter/material.dart';

import '../../../support/components/default_new_scaffold.dart';

abstract class TransferRequestViewModelProtocol with ChangeNotifier {}

class TransferRequestView extends StatelessWidget {
  final TransferRequestViewModelProtocol viewModel;

  const TransferRequestView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return DefaultNewScaffold(
        title: 'Transferências',
        body: RefreshIndicator(
            onRefresh: () async {},
            child: Stack(children: [
              ListView(
                physics: const AlwaysScrollableScrollPhysics(),
              ),
              AnimatedBuilder(
                  animation: viewModel,
                  builder: (_, __) {
                    return const Column(children: [
                      SizedBox(height: 24),
                    ]);
                  })
            ])));
  }
}
