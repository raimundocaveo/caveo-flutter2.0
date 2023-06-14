import 'package:flutter/material.dart';

import '../../../support/components/default_new_scaffold.dart';
import '../../../support/utils/localize.dart';

abstract class ServiceTypeViewModelProtocol with ChangeNotifier {}

class ServiceTypeView extends StatelessWidget {
  final ServiceTypeViewModelProtocol? viewModel;
  final l10n = Localize.instance.l10n;

  ServiceTypeView({super.key, this.viewModel});

  @override
  Widget build(BuildContext context) {
    return DefaultNewScaffold(
      title: l10n.homeViewServicesLabel,
      body: Container(),
    );
  }
}
