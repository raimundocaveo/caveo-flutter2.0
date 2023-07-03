import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../shared/utils/currency _input_formatter.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/localize.dart';
import '../components/service_form_step.dart';

abstract class ServicePriceViewModelProtocol {
  String get serviceDate;
  String get clientName;
  String get serviceType;

  void didChangePrice(String text);
  void didTapNext();
}

class ServicePriceView extends StatelessWidget {
  final ServicePriceViewModelProtocol viewModel;
  const ServicePriceView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;
    return ServiceFormStep(
      title: 'Qual foi o valor?',
      serviceType: viewModel.serviceType,
      clientName: viewModel.clientName,
      serviceDate: viewModel.serviceDate,
      onTapContinue: viewModel.didTapNext,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.serviceDescriptionInformDescriptionLabel,
            style: AppFonts.golosTextMedium(14, AppColors.darkGrey),
          ),
          const SizedBox(height: 12),
          TextFormField(
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              CurrencyInputFormatter(),
            ],
            keyboardType: TextInputType.number,
            onChanged: viewModel.didChangePrice,
            style: AppFonts.golosTextRegular(14, AppColors.darkGrey),
            decoration: InputDecoration(
              hintText: 'R\$ x.xxx.xx',
              hintStyle: AppFonts.golosTextRegular(14, AppColors.lightGrey04),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: AppColors.lightGrey04.withOpacity(0.5)),
                borderRadius: BorderRadius.circular(30.0),
              ),
              border: OutlineInputBorder(
                borderSide: BorderSide(color: AppColors.blueHight.withOpacity(0.5)),
                borderRadius: BorderRadius.circular(30.0),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
