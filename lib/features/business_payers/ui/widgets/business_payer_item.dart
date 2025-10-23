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
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            flex: 8,
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(Tokens.spacing.s12),
              child: Padding(
                padding: EdgeInsets.all(Tokens.spacing.s12),
                child: CustomListItem(
                  title: documentNumber ?? '-',
                  description: enterpriseName,
                ),
              ),
            ),
          ),
          InkWell(
            borderRadius: BorderRadius.circular(Tokens.spacing.s12),
            onTap: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                builder: (context) => TrayWidget(children: trayOptions),
              );
            },
            child: Container(
              width: Tokens.spacing.s48,
              alignment: Alignment.center,
              child: Icon(
                Icons.more_vert_outlined,
                color: Tokens.colors.neutral.s500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
