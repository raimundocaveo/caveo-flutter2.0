import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';
import 'digital_certificate_radio_item_widget.dart';
import 'digital_certificate_radio_options.dart';

class DigitalCertificateRadioWidget extends StatefulWidget {
  final int selectedIndex;
  final Function(int, DigitalCertificateRadioOption) onSelectionChanged;
  final List<DigitalCertificateRadioOption> options;

  const DigitalCertificateRadioWidget({
    super.key,
    this.selectedIndex = 0,
    required this.onSelectionChanged,
    required this.options,
  });

  @override
  State<DigitalCertificateRadioWidget> createState() => _DigitalCertificateRadioWidgetState();
}

class _DigitalCertificateRadioWidgetState extends State<DigitalCertificateRadioWidget> {
  int? _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.selectedIndex;
  }

  void _onSelectionChanged(int index, DigitalCertificateRadioOption option) {
    setState(() {
      _selectedIndex = index;
    });
    widget.onSelectionChanged(index, option);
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
        final isSelected = _selectedIndex == index;
        return DigitalCertificateRadioItemWidget(
          option: option,
          isSelected: isSelected,
          onTap: () => _onSelectionChanged(index, option),
        );
      },
    );
  }
}
