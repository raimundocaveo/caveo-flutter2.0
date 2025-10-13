import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../../design-system/tokens.dart';
import '../../../../../support/components/default_new_scaffold.dart';
import 'business_payer_list_item.dart';

class BusinessPayerEditScreen extends StatefulWidget {
  const BusinessPayerEditScreen({super.key});

  @override
  State<BusinessPayerEditScreen> createState() =>
      _BusinessPayerEditScreenState();
}

class _BusinessPayerEditScreenState extends State<BusinessPayerEditScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultNewScaffold(
      title: 'Cadastro de cliente',
      body: RefreshIndicator(
        onRefresh: () async => {},
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(Tokens.spacing.s20),
            child: AnimatedBuilder(
              animation: ,
              builder: (context, snapshot) {
                return Skeletonizer(
                  enabled: ,
                  child: Column(
                    children: [
                      Text(
                        'Aqui você pode editar os dados do seu cliente',
                        style: Tokens.typography.heading02Bold.copyWith(
                          color: Tokens.colors.neutralDark.s600,
                        ),
                      ),
                      SizedBox(height: Tokens.spacing.s16),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          border: Border.all(
                            color: Tokens.colors.lightBackground.s600,
                          ),
                          borderRadius: BorderRadius.circular(Tokens.spacing.s8),
                        ),
                        child: const BusinessPayerListItem(),
                      ),
                      SizedBox(height: Tokens.spacing.s24),
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Tokens.colors.lightBackground.s500,
                          borderRadius: BorderRadius.circular(Tokens.spacing.s16),
                        ),
                        child: ListTile(
                          leading: Icon(
                            Icons.info_outline,
                            color: Tokens.colors.neutralDark.s500,
                          ),
                          title: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Não é possível editar dados da empresa',
                                style: Tokens.typography.paragraph01Medium.copyWith(
                                  color: Tokens.colors.neutralDark.s600,
                                ),
                              ),
                              SizedBox(height: Tokens.spacing.s8),
                              Text(
                                'Pois são informações do governo. Se precisar de outro CNPJ do mesmo cliente, crie um novo.',
                                style:
                                    Tokens.typography.paragraph02Regular.copyWith(
                                  color: Tokens.colors.neutralDark.s500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                );
              }
            ),
          ),
        ),
      ),
    );
  }
}
