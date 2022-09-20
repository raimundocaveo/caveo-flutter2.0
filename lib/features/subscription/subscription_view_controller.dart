import 'package:flutter/material.dart';

import '../../shared/screens/auth/login.dart';
import 'subscription_view.dart';

enum SubscriptMode { active, cancelled }

abstract class SubscriptionProtocol extends SubscriptionViewModelProtocol {
  void Function() signOut;
}

class SubscriptionViewController extends StatefulWidget {
  final SubscriptionProtocol viewModel;
  static const String route = '/subscription';

  const SubscriptionViewController({Key key, this.viewModel}) : super(key: key);

  @override
  State<SubscriptionViewController> createState() => _SubscriptionViewControllerState();
}

class _SubscriptionViewControllerState extends State<SubscriptionViewController> {
  @override
  void initState() {
    _bind();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SubscriptionView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.signOut = () {
      Navigator.push(context, MaterialPageRoute(builder: (_) => const Login()));
    };
  }
}
