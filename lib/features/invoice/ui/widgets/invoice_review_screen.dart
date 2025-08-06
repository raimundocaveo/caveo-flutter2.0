import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/gradient_background/header_backgroud.dart';
import '../../../../support/components/default_new_scaffold.dart';
import '../viewmodel/invoice_viewmodel.dart';

class InvoiceReviewScreen extends StatefulWidget {
  const InvoiceReviewScreen({super.key});

  @override
  State<InvoiceReviewScreen> createState() => _InvoiceReviewScreenState();
}

class _InvoiceReviewScreenState extends State<InvoiceReviewScreen> {
  @override
  Widget build(BuildContext context) {
    final invoiceViewModel = context.watch<InvoiceViewModel>();

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HeaderBackground(
              titleColor: Tokens.colors.neutralLight.s500,
              title: 'Revise as informações antes da emissão',
              description:
                  'Antes de emitirmos garanta que todas as informações estão corretas para a emissão da nota.',
              descriptionColor: Tokens.colors.neutralLight.s600,
              backgroundColor: Tokens.colors.darkBackground.s500,
            ),
            SizedBox(height: Tokens.spacing.s20),
            const Stack(
              children: [InvoiceReviewItemWidget()],
            ),
          ],
        ),
      ),
    );
  }
}

class InvoiceReviewItemWidget extends StatelessWidget {
  const InvoiceReviewItemWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final invoiceViewModel = context.watch<InvoiceViewModel>();
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: EdgeInsets.symmetric(
            vertical: Tokens.spacing.s16, horizontal: Tokens.spacing.s20),
        child: Row(
          children: [
            Icon(
              Icons.edit_document,
              size: Tokens.spacing.s24,
              color: Tokens.colors.neutralDark.s500,
            ),
            SizedBox(width: Tokens.spacing.s12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Cliente',
                    style: Tokens.typography.paragraph02Medium.copyWith(
                      color: Tokens.colors.neutralDark.s500,
                    )),
                SizedBox(height: Tokens.spacing.s8),
                Text('Hospital Sírio-Libanês',
                    style: Tokens.typography.paragraph01Medium.copyWith(
                      color: Tokens.colors.neutralDark.s500,
                    )),
              ],
            ),
            const Spacer(),
            InkWell(
              onTap: () {},
              child: Text(
                'Alterar',
                style: Tokens.typography.paragraph01Medium.copyWith(
                  color: Tokens.colors.brandGreen.s700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
