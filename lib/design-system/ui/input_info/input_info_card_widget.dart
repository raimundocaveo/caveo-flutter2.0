import 'package:flutter/material.dart';

import '../../tokens.dart';
import 'input_info_card_row_widget.dart';

class InputInfoRow {
  final String label;
  final String value;
  final String? subText;
  final String? tag;
  final VoidCallback onTap;

  InputInfoRow({
    required this.label,
    required this.value,
    this.subText,
    this.tag,
    required this.onTap,
  });
}

class InputInfoCard extends StatelessWidget {
  final List<InputInfoRow> rows;

  const InputInfoCard({super.key, required this.rows});

  @override
  Widget build(BuildContext context) {
    return Material(
      clipBehavior: Clip.hardEdge,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: Tokens.colors.neutral.s300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: _buildRows(context),
      ),
    );
  }

  List<Widget> _buildRows(BuildContext context) {
    final children = <Widget>[];

    for (var i = 0; i < rows.length; i++) {
      children.add(InputInfoCardRowWidget(
        label: rows[i].label,
        value: rows[i].value,
        subText: rows[i].subText,
        tag: rows[i].tag,
        onTap: rows[i].onTap,
      ));
    }

    return children;
  }
}
