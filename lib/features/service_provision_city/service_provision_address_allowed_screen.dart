import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../design-system/tokens.dart';
import '../../design-system/ui/text_input/outline_text_input.dart';
import '../../support/components/default_new_scaffold.dart';
import '../invoice/ui/viewmodel/invoice_form_viewmodel.dart';
import '../invoice/ui/viewmodel/invoice_viewmodel.dart';

class ServiceProvisionAddressAllowedScreen extends StatefulWidget {
  const ServiceProvisionAddressAllowedScreen({super.key});

  @override
  State<ServiceProvisionAddressAllowedScreen> createState() =>
      _ServiceProvisionAddressAllowedScreenState();
}

class _ServiceProvisionAddressAllowedScreenState
    extends State<ServiceProvisionAddressAllowedScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final invoiceViewModel = context.watch<InvoiceViewModel>();
    final invoiceFormViewModel = context.watch<InvoiceFormViewModel>();

    final filteredCities = invoiceViewModel.allowedCities
        .where((c) =>
            c.displayName.toLowerCase().contains(_query.toLowerCase()) ||
            c.name.toLowerCase().contains(_query.toLowerCase()))
        .toList();

    return DefaultNewScaffold(
      title: '',
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: Tokens.spacing.s20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Informe a cidade que prestou serviço',
              style: Tokens.typography.heading02Medium.copyWith(
                color: Tokens.colors.neutralDark.s500,
              ),
            ),
            SizedBox(height: Tokens.spacing.s20),
            OutlineTextInput(
              leftIcon: Icon(
                Icons.search_outlined,
                color: Tokens.colors.neutralDark.s500,
              ),
              onChanged: (value) => setState(() => _query = value),
            ),
            SizedBox(height: Tokens.spacing.s12),
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.zero,
                itemBuilder: (context, index) {
                  final city = filteredCities[index];
                  final selected =
                      invoiceFormViewModel.invoice.serviceCity.city ==
                          city.name;
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    title: Text(
                      city.displayName,
                      style: Tokens.typography.paragraph01Medium.copyWith(
                        color: selected
                            ? Tokens.colors.brand.s700
                            : Tokens.colors.neutralDark.s500,
                      ),
                    ),
                    onTap: () {
                      invoiceFormViewModel.updateServiceCity(city);
                      context.pop();
                    },
                    trailing: selected
                        ? Icon(Icons.check, color: Tokens.colors.brand.s700)
                        : null,
                  );
                },
                separatorBuilder: (context, index) =>
                    SizedBox(height: Tokens.spacing.s8),
                itemCount: filteredCities.length,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
