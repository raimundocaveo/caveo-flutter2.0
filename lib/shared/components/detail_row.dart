import 'package:flutter/material.dart';

import '../../support/styles/application_typography.dart';

class DetailRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;
  final Widget trailing;
  const DetailRow({this.icon, @required this.title, @required this.body, this.trailing});

  Widget get _subtitleWidget {
    if (body == null) return Container();

    return Text(body, style: ApplicationTypography.label6sp);
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Padding(
        child: Icon(icon, size: 30),
        padding: const EdgeInsets.only(top: 6),
      ),
      title: Text(
        title,
        style: ApplicationTypography.poppinsSemiBoldDark14,
      ),
      subtitle: _subtitleWidget,
      trailing: trailing,
    );
  }
}
