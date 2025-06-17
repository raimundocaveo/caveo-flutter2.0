import 'package:flutter/material.dart';

import '../../tokens.dart';
import 'input_info_card_row_widget.dart';

class InputInfoRow {
  final String label;
  final String? value;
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
  final List<InputInfoRow>? rows;
  final List<Widget>? children;

  const InputInfoCard({
    super.key,
    this.rows,
    this.children,
  }) : assert(
          rows != null || children != null,
          'Either rows or children must be provided',
        );

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Tokens.colors.lightBackground.s500,
      clipBehavior: Clip.hardEdge,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: Tokens.colors.lightBackground.s500),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: _buildContent(),
      ),
    );
  }

  List<Widget> _buildContent() {
    if (children != null) {
      return children!;
    }

    return _buildRows();
  }

  List<Widget> _buildRows() {
    final result = <Widget>[];

    for (var i = 0; i < rows!.length; i++) {
      result.add(InputInfoCardRowWidget(
        label: rows![i].label,
        value: rows![i].value,
        subText: rows![i].subText,
        tag: rows![i].tag,
        onTap: rows![i].onTap,
      ));
    }

    return result;
  }
}
