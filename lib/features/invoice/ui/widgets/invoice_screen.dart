import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import '../../../../design-system/tokens.dart';
import '../../../../support/components/default_new_scaffold.dart';
import 'invoice_container_widget.dart';

class InvoiceScreen extends StatefulWidget {
  const InvoiceScreen({super.key});

  @override
  State<InvoiceScreen> createState() => _InvoiceScreenState();
}

class _InvoiceScreenState extends State<InvoiceScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultNewScaffold(
        title: 'Notas Fiscais',
        body: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: Tokens.spacing.s20, vertical: Tokens.spacing.s32),
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Nota Fiscal mais recente',
                      style: Tokens.typography.paragraph01Medium.copyWith(
                        color: Tokens.colors.neutral.s500,
                      ),
                    ),
                    SizedBox(height: Tokens.spacing.s12),
                    const InvoiceContainerWidget()
                  ],
                ),
              )
            ],
          ),
        ));
  }
}
