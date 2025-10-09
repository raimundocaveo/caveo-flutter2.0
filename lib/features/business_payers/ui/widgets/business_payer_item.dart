import 'package:flutter/material.dart';
import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/custom_list_item/custom_list_item.dart';
import '../../../../design-system/ui/tray/tray_widget.dart';

class BusinessPayerItemWidget extends StatelessWidget {
  final String? documentNumber;
  final String enterpriseName;
  final VoidCallback onTap;
  final List<Widget> trayOptions;

  const BusinessPayerItemWidget({
    super.key,
    required this.documentNumber,
    required this.enterpriseName,
    required this.onTap,
    required this.trayOptions,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(Tokens.spacing.s12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: const BoxDecoration(
            color: Colors.transparent,
          ),
          child: Padding(
            padding: EdgeInsets.all(Tokens.spacing.s12),
            child: CustomListItem(
              onTap: onTap,
              title: documentNumber ?? '-',
              description: enterpriseName,
              trayOptions: trayOptions,
            ),
          ),
        ),
      ),
    );
  }
}
