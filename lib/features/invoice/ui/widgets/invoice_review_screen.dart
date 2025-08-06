import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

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
    return DefaultNewScaffold(
      title: 'Review Invoice',
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Review Invoice',
              ),
              SizedBox(height: 16.0),
              Text(invoiceViewModel.invoice.description.description),
            ],
          ),
        ),
      ),
    );
  }
}
