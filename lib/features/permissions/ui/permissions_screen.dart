import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../design-system/elements/fail_to_load_bottomsheet.dart';
import '../../../design-system/elements/unretriable_error_bottomsheet.dart';
import '../../../design-system/tokens.dart';
import '../viewmodels/permissions_viewmodel.dart';

class PermissionsScreen extends StatefulWidget {
  final RouteSettings? desiredRoute;

  const PermissionsScreen({super.key, this.desiredRoute});

  @override 
  State<PermissionsScreen> createState() => _PermissionsScreenState();
}

class _PermissionsScreenState extends State<PermissionsScreen> {
  late PermissionsViewModel _viewModel;
  bool hasRetried = false;
  
  @override
  void initState() {
    super.initState();
    _viewModel = context.read<PermissionsViewModel>();
    _viewModel.loadCommand.addListener(_loadListener);
    _viewModel.loadCommand.execute();
  }

  @override
  void dispose() {
    _viewModel.loadCommand.removeListener(_loadListener);
    super.dispose();
  }

  Future<void> _loadListener() async {
    if(_viewModel.loadCommand.isSuccess && !hasRetried) {
      await showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        isDismissible: false,
        elevation: 0,
        builder: (_) {
          return FailToLoadBottomsheetWidget(
            onTapTryAgain:  () async {
              await _viewModel.loadCommand.execute();
              hasRetried = true;
            },
          );
        },
      );

      return;
    }

    if(_viewModel.loadCommand.isSuccess) {
      await showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        isDismissible: false,
        elevation: 0,
        builder: (_) {
          return UnretriableErrorBottomsheetWidget(
            onTap:  () async {
              // TODO: Implementar ação de contato com o suporte
            },
          );
        },
      );

      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewmodel = context.watch<PermissionsViewModel>();

    return Scaffold(
      backgroundColor: Tokens.colors.lightBackground.s500,
      body: SafeArea(
        child: Container(),
      ),
    );
  }
}
