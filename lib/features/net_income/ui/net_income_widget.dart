import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../design-system/tokens.dart';
import '../../../design-system/ui/alert/alert.dart';
import '../../../support/extensions/date_time_formatter.dart';
import 'net_income_row_widget.dart';
import 'net_income_viewmodel.dart';

class NetIncomeWidget extends StatefulWidget {
  const NetIncomeWidget({super.key});

  @override
  State<NetIncomeWidget> createState() => _NetIncomeWidgetState();
}

class _NetIncomeWidgetState extends State<NetIncomeWidget> {
  @override
  Widget build(BuildContext context) {
    final vm = context.watch<NetIncomeViewModel>();
    final now = DateTime.now();
    return AnimatedBuilder(
        animation: vm.simulateCommand,
        builder: (context, snapshot) {
          return Skeletonizer(
            enabled: vm.simulateCommand.isRunning,
            child: Alert(
              type: AlertType.success,
              body: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Esta é apenas uma simulação',
                    style: Tokens.typography.heading02Medium.copyWith(
                      color: Tokens.colors.neutralDark.s600,
                    ),
                  ),
                  SizedBox(height: Tokens.spacing.s8),
                  Text(
                    'Para garantir previsibilidade no pagamento dos seus tributos, consideramos o seu faturamento mensal juntamente com o valor da nota fiscal.',
                    style: Tokens.typography.paragraph01Regular
                        .copyWith(color: Tokens.colors.neutralDark.s500),
                  ),
                  SizedBox(height: Tokens.spacing.s8),
                  NetIncomeRowWidget(
                    icon: Icons.drive_folder_upload,
                    label: 'Valor da nota',
                    value: vm.simulateCommand.isSuccess ||
                            vm.simulateCommand.isFailure
                        ? vm.result?.value.toMoney() ?? 'R\$ 0,00'
                        : '-',
                  ),
                  NetIncomeRowWidget(
                    icon: Icons.money_off_csred_outlined,
                    label: 'Tributos desta nota',
                    value: vm.result?.totalTaxes.toMoney() ?? 'R\$ 0,00',
                  ),
                  NetIncomeRowWidget(
                    icon: Icons.money_off_csred_outlined,
                    label: 'Total a receber',
                    value: vm.result?.netIncome.toMoney() ?? 'R\$ 0,00',
                  ),
                  SizedBox(height: Tokens.spacing.s8),
                  Divider(
                    color: Tokens.colors.darkBackground.s50,
                  ),
                  SizedBox(height: Tokens.spacing.s8),
                  Center(
                    child: Text(
                      'Seus tributos vencem em ${DateFormat('MMMM/yyyy', Localizations.localeOf(context).languageCode).format(DateTime(now.year, now.month + 1, now.day))}',
                      textAlign: TextAlign.center,
                      style: Tokens.typography.paragraph01Regular.copyWith(
                        color: Tokens.colors.neutralDark.s500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        });
  }
}
