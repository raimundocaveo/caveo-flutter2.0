import 'package:flutter/material.dart';

import '../../tokens.dart';
import '../tray/tray_widget.dart';

class CustomListItem extends StatelessWidget {
  final VoidCallback onTap;
  final String title;
  final String description;
  final List<Widget> trayOptions;

  const CustomListItem({
    super.key,
    required this.onTap,
    required this.title,
    required this.description,
    required this.trayOptions,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(Tokens.spacing.s12),
      clipBehavior: Clip.antiAlias,
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.transparent,
        ),
        child: Row(
          children: [
            const Expanded(
              child: InvoiceContainerIcon(),
            ),
            SizedBox(width: Tokens.spacing.s12),
            Expanded(
              flex: 7,
              child: InvoiceContainerContent(
                documentNumber: title,
                enterpriseName: description,
              ),
            ),
            SizedBox(width: Tokens.spacing.s12),
            Expanded(
              child: InkWell(
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    builder: (context) {
                      return TrayWidget(
                        children: trayOptions,
                      );
                    },
                  );
                },
                child: SizedBox(
                  width: Tokens.spacing.s28,
                  height: Tokens.spacing.s28,
                  child: Icon(
                    Icons.more_vert_outlined,
                    color: Tokens.colors.neutral.s500,
                  ),
                ),
              ),
            ),
          ],
        ),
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
        color: Tokens.colors.lightBackground.s500,
        borderRadius: BorderRadius.circular(Tokens.spacing.s4),
      ),
      padding: EdgeInsets.all(Tokens.spacing.s8),
      child: Icon(
        Icons.domain_outlined,
        color: Tokens.colors.neutralDark.s500,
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
    return Column(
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
    );
  }
}
