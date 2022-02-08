import 'package:flutter/material.dart';

class DetailRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;
  const DetailRow({this.icon, @required this.title, @required this.body});

  Widget _buildRow(BuildContext context, {Widget child}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 36,
          child: Padding(
            padding: EdgeInsets.all(8),
            child: Icon(
              icon,
              size: 16.0,
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(8),
            child: child,
          ),
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> lines = [];

    if (title != null && title.isNotEmpty) {
      lines.addAll([
        Text(title,
            style: Theme.of(context)
                .textTheme
                .bodyText1
                .copyWith(fontWeight: FontWeight.bold)),
        SizedBox(
          height: 4,
        ),
      ]);
    }

    lines.add(Text(body ?? "", style: Theme.of(context).textTheme.caption));

    return _buildRow(context,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: lines,
        ));
  }
}
