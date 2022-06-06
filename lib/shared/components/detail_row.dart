import 'package:flutter/material.dart';

import '../utils/app_text_styles.dart';

class DetailRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;
  const DetailRow({this.icon, @required this.title, @required this.body});

  Text get hasExistsText {
    if (body != null) {
      return Text(body, style: TextStyles.label6sp);
    }
    return const Text('');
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
        style: TextStyles.poppinsSemiBoldDark14,
      ),
      subtitle: hasExistsText,
    );
  }
}
