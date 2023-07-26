import 'package:flutter/material.dart';

import '../../models/agency_bank.dart';
import '../../support/components/custom_snack_bar.dart';
import '../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../support/extensions/snack_bar_extension.dart';
import '../../support/utils/constants.dart';
import '../../support/utils/localize.dart';
import '../select_bank/di/select_bank_factory.dart';
import 'bank_data_view.dart';

abstract class BankDataProtocol extends BankDataViewModelProtocol {
  void Function(String error)? onFailureBankData;
  void Function()? onSaveBankData;
  void Function()? onTapSelectBank;

  void loadContent();
  void updateAgencyBank(AgencyBank? agencyBank);
}

class BankDataViewController extends StatefulWidget {
  final BankDataProtocol viewModel;

  const BankDataViewController({super.key, required this.viewModel});

  @override
  State<BankDataViewController> createState() => _BankDataViewControllerState();
}

class _BankDataViewControllerState extends State<BankDataViewController> {
  final l10n = Localize.instance.l10n;

  @override
  void initState() {
    super.initState();
    _bind();
    widget.viewModel.loadContent();
  }

  @override
  Widget build(BuildContext context) {
    return BankDataView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onSaveBankData = () {
      showSnackBar(CustomSnackBar(text: l10n.bankDataSavedBankDataMessage));
    };

    widget.viewModel.onFailureBankData = (error) {
      showDefaultBottomSheet(
        height: 440,
        title: l10n.alertTryAgainLaterTitle,
        iconPath: Constants.icRedClosePath,
        message: error,
        cancelButtonLabel: l10n.closeLabel,
        onTapCancelButton: Navigator.of(context).pop,
      );
    };
    widget.viewModel.onTapSelectBank = () {
      Navigator.pushNamed(context, SelectBankFactory.route).then((bank) {
        if (bank == null) return;

        widget.viewModel.updateAgencyBank(bank as AgencyBank);
      });
    };
  }
}
