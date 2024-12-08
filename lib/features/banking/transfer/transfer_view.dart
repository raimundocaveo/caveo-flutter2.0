import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../../support/components/default_new_scaffold.dart';

abstract class TransferViewModelProtocol with ChangeNotifier {}

class TransferView extends StatelessWidget {
  final TransferViewModelProtocol viewModel;

  const TransferView({super.key, required this.viewModel});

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
