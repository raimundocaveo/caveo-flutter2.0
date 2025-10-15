import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../design-system/tokens.dart';
import '../../../../../design-system/ui/button.dart';
import '../../../../../support/components/default_new_scaffold.dart';
import '../../../../../support/utils/accounting_app_routes.dart';
import '../../view_model/create_payer_viewmodel.dart';
import 'business_payer_resume_item.dart';

class BusinessPayerReviewScreen extends StatefulWidget {
  const BusinessPayerReviewScreen({super.key});

  @override
  State<BusinessPayerReviewScreen> createState() =>
      _BusinessPayerReviewScreenState();
}

class _BusinessPayerReviewScreenState extends State<BusinessPayerReviewScreen> {
  @override
  Widget build(BuildContext context) {
    final vm = context.watch<CreatePayerViewModel>();
    return DefaultNewScaffold(
      title: 'Cadastro de cliente PJ',
      body: SingleChildScrollView(
        padding: EdgeInsets.all(Tokens.spacing.s20),
        child: AnimatedBuilder(
          animation: vm.consultEnterpriseCommand,
          builder: (context, snapshot) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BusinessPayerResumeItem(
                  icon: Icons.business_center_outlined,
                  title: vm.enterpriseData.name,
                  subtitle: vm.enterpriseData.documentNumber.formattedValue,
                ),
                SizedBox(height: Tokens.spacing.s20),
                BusinessPayerResumeItem(
                  icon: Icons.local_activity_outlined,
                  title: 'Atividade',
                  subtitle: vm.enterpriseData.activity.description,
                ),
                SizedBox(height: Tokens.spacing.s20),
                BusinessPayerResumeItem(
                  icon: Icons.health_and_safety_outlined,
                  title: 'Endereço',
                  subtitle: vm.enterpriseData.address.formatAddress(),
                ),
              ],
            );
          },
        ),
      ),
      bottomNavigationBar: SafeArea(
        minimum: EdgeInsets.all(Tokens.spacing.s20),
        child: ButtonWidget(
          text: 'Confirmar',
          onPressed: () {
            Navigator.of(context).pushNamed(
              AccountingAppRoutes.businessPayerEmail,
            );
          },
        ),
      ),
    );
  }
}
