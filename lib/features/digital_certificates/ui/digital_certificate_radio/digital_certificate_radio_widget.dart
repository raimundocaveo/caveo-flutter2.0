import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';
import 'digital_certificate_radio_item_widget.dart';
import 'digital_certificate_radio_options.dart';

class DigitalCertificateRadioWidget extends StatefulWidget {
  final int? selectedId;
  final Function(int, DigitalCertificateRadioOption) onSelectionChanged;
  final List<DigitalCertificateRadioOption> options;

  const DigitalCertificateRadioWidget({
    super.key,
    this.selectedId,
    required this.onSelectionChanged,
    required this.options,
  });

  @override
  State<DigitalCertificateRadioWidget> createState() => _DigitalCertificateRadioWidgetState();
}

class _DigitalCertificateRadioWidgetState extends State<DigitalCertificateRadioWidget> {
  int? _selectedId;

  @override
  void initState() {
    super.initState();
    _selectedId = widget.selectedId;
  }

  void _onSelectionChanged(int id, DigitalCertificateRadioOption option) {
    setState(() {
      _selectedId = id;
    });

    widget.onSelectionChanged(id, option);
  }

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: widget.options.length,
      separatorBuilder: (context, index) => SizedBox(height: Tokens.spacing.s16),
      itemBuilder: (context, index) {
        final option = widget.options[index];
        final isSelected = _selectedId == option.id;
        return DigitalCertificateRadioItemWidget(
          option: option,
          isSelected: isSelected,
          onTap: () => _onSelectionChanged(option.id, option),
        );
      },
    );
  }
}
