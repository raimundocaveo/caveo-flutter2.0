import 'package:flutter/material.dart';
import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/custom_list_item/custom_list_item.dart';
import '../../../../design-system/ui/tray/tray_widget.dart';

class NaturalPersonPayerItemWidget extends StatelessWidget {
  final String? documentNumber;
  final String enterpriseName;
  final VoidCallback onTap;
  final List<Widget> trayOptions;

  const NaturalPersonPayerItemWidget({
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
          Expanded(
            flex: 2,
            child: InkWell(
              borderRadius: BorderRadius.circular(Tokens.spacing.s12),
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  builder: (context) => TrayWidget(children: trayOptions),
                );
              },
              child: Container(
                alignment: Alignment.center,
                child: Icon(
                  Icons.more_vert_outlined,
                  color: Tokens.colors.neutral.s500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class InvoiceContainerContent extends StatelessWidget {
  final String documentNumber;
  final String enterpriseName;
  const InvoiceContainerContent({
    super.key,
    required this.documentNumber,
    required this.enterpriseName,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            enterpriseName,
            style: Tokens.typography.paragraph01Medium.copyWith(
              color: Tokens.colors.neutralDark.s800,
            ),
          ),
          Text(
            documentNumber,
            style: Tokens.typography.paragraph02Medium.copyWith(
              color: Tokens.colors.neutralDark.s500,
            ),
          ),
        ],
      ),
    );
  }
}

class InvoiceContainerIcon extends StatelessWidget {
  const InvoiceContainerIcon({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Tokens.colors.brandGreen.s50,
        borderRadius: BorderRadius.circular(Tokens.spacing.s4),
      ),
      padding: EdgeInsets.all(Tokens.spacing.s8),
      child: Icon(
        Icons.local_hospital_rounded,
        color: Tokens.colors.neutralDark.s500,
      ),
    );
  }
}
