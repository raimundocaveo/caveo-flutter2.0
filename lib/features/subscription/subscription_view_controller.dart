import 'package:flutter/material.dart';

import '../../shared/screens/auth/login.dart';
import 'subscription_view.dart';

abstract class SubscriptionProtocol extends SubscriptionViewModelProtocol {
  void Function() onTapSignOut;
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
    widget.viewModel.onTapSignOut = () {
      Navigator.pushAndRemoveUntil(
          context, MaterialPageRoute(builder: (context) => const Login()), ModalRoute.withName('/'));
    };
  }
}
