import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../models/agency_bank.dart';
import '../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../support/utils/constants.dart';
import '../../support/utils/localize.dart';
import 'select_bank_view.dart';

abstract class SelectBankProtocol extends SelectBankViewModelProtocol {
  void Function(AgencyBank agencyBank)? onTapAgencyBank;
  void Function(String error)? onFailureBanks;
  void loadContent();
}

class SelectBankViewController extends StatefulWidget {
  final SelectBankProtocol viewModel;
  const SelectBankViewController({super.key, required this.viewModel});

  @override
  State<SelectBankViewController> createState() => _SelectBankViewControllerState();
}

class _SelectBankViewControllerState extends State<SelectBankViewController> {
  final l10n = Localize.instance.l10n;

  @override
  void initState() {
    super.initState();
    _bind();
    widget.viewModel.loadContent();
  }

  @override
  Widget build(BuildContext context) {
    return SelectBankView(
      viewModel: widget.viewModel,
    );
  }

  void _bind() {
    widget.viewModel.onTapAgencyBank = (agencyBank) {
      context.pop(agencyBank);
    };

    widget.viewModel.onFailureBanks = (error) {
      showDefaultBottomSheet(
                context: context,                        

        title: l10n.alertTryAgainLaterTitle,
        iconPath: Constants.icRedClosePath,
        message: error,
        buttonFontSize: 16,
        cancelButtonLabel: l10n.closeLabel,
        onTapCancelButton: context.pop,
      );
    };
  }
}
