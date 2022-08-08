import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../support/components/continue_button.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/event_trigger.dart';
import '../../components/form_view.dart';
import '../../models/bank_data_model.dart';
import '../../models/bank_model.dart';
import '../../services/bank_data_service.dart';
import '../../services/bank_service.dart';
import '../../utils/alert_utils.dart';
import '../../utils/input.dart';
import '../faturas/fatura_main.dart';
import '../menu/profile_page.dart';
import 'widgets/selection_input_widget.dart';

class BankView extends StatefulWidget {
  final bool firstRegister;

  const BankView({Key key, this.firstRegister = false}) : super(key: key);

  @override
  State<BankView> createState() => _BankViewState();
}

class _BankViewState extends State<BankView> {
  String idBank;
  String labelButton;
  String bankCode;
  BankService serviceBankList;
  BankDataService serviceBankData;
  Future<BankDataModel> firstBankAccount;
  final TextEditingController _controllerBankAgencyInput = TextEditingController();
  final TextEditingController _controllerBankAccountInput = TextEditingController();
  final TextEditingController _controllerBankNameInput = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    serviceBankList = Provider.of<BankService>(context, listen: false);
    serviceBankData = Provider.of<BankDataService>(context, listen: false);
    firstBankAccount = serviceBankData.getFirstBankAccount();
    EventTrigger.triggerEvent(event: Event.visualizou_dados_bancarios);
  }

  @override
  void dispose() {
    _controllerBankNameInput.dispose();
    _controllerBankAgencyInput.dispose();
    _controllerBankAccountInput.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FormView(
      pageTitle: 'Dados bancários',
      title: 'Digite os dados da sua conta',
      content: FutureBuilder<BankDataModel>(
          future: firstBankAccount,
          builder: (_, AsyncSnapshot<BankDataModel> snapshot) {
            if (snapshot.hasData) {
              _initFormHelper(snapshot.data);
              if (snapshot.data != null) {
                return _formWidget;
              } else {
                return Container(
                  padding: const EdgeInsets.only(top: 18),
                  alignment: Alignment.center,
                  child: const Text(
                    'Vazio',
                    style: ApplicationTypography.labelTextinput,
                  ),
                );
              }
            } else if (snapshot.hasError) {
              return _formWidget;
            } else {
              return const Expanded(
                child: Center(
                  child: CircularProgressIndicator(),
                ),
              );
            }
          }),
    );
  }

  Widget get _formWidget {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Form(
            key: _formKey,
            child: ListView(
              shrinkWrap: true,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
              children: [
                const SizedBox(height: 20),
                SelectionInputWidget(
                  service: serviceBankList,
                  textFieldFunction: (BankModel value) {
                    _controllerBankNameInput.text = value.name;
                    bankCode = value.code;
                  },
                  inputTextController: _controllerBankNameInput,
                ),
                const SizedBox(height: 20),
                ClearableInput(
                  labelText: 'Agência',
                  keyboardType: const TextInputType.numberWithOptions(signed: true, decimal: true),
                  controller: _controllerBankAgencyInput,
                  validator: (String val) {
                    if (val.isEmpty) {
                      return 'Informe a agência';
                    }
                  },
                  onChange: () => _formKey.currentState.save(),
                ),
                const SizedBox(height: 20),
                ClearableInput(
                  labelText: 'Conta',
                  keyboardType: const TextInputType.numberWithOptions(signed: true, decimal: true),
                  controller: _controllerBankAccountInput,
                  validator: (String val) {
                    if (val.isEmpty) {
                      return 'Informe a conta';
                    }
                  },
                  onChange: () => _formKey.currentState.save(),
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 18),
            child: ContinueButton(
              submitProgress: true,
              label: labelButton,
              onPressed: _registerBank,
            ),
          ),
        ],
      ),
    );
  }

  void _initFormHelper(BankDataModel item) {
    idBank = item.id;
    _controllerBankNameInput.text = item.bankName;
    _controllerBankAccountInput.text = item.account;
    _controllerBankAgencyInput.text = item.agency;
    if (item.account != '') {
      labelButton = 'Atualizar';
    }
  }

  Future<void> _registerBank() async {
    _formKey.currentState.validate();
    _formKey.currentState.save();

    if (_controllerBankNameInput.text == '') {
      AlertUtils.notifyError(context: context, message: 'Informe todos os dados');
    }

    if (_formKey.currentState.validate() && _controllerBankNameInput.text != '') {
      final dataBank = BankDataModel(
        id: idBank,
        bankCode: bankCode,
        bankName: _controllerBankNameInput.text,
        agency: _controllerBankAgencyInput.text,
        account: _controllerBankAccountInput.text,
      );
      try {
        if (idBank == null) {
          final response = await serviceBankData.create(dataBank);
          if (response.ok) {
            AlertUtils.notifySuccess(context: context, message: 'Conta bancária registrada.');
          }
        } else {
          await serviceBankData.update(dataBank);
          AlertUtils.notifySuccess(context: context, message: 'Conta bancária atualizada.');
        }
      } on Exception catch (_) {
        AlertUtils.notifyError(context: context);
      }
      if (widget.firstRegister) {
        return await Future.delayed(const Duration(seconds: 1)).then((value) => Navigator.pushAndRemoveUntil(
            context, MaterialPageRoute(builder: (context) => const FaturaMain()), (r) => r.isFirst));
      }
      return await Future.delayed(const Duration(seconds: 1)).then((value) => Navigator.pushAndRemoveUntil(
          context, MaterialPageRoute(builder: (context) => const ProfilePage()), (r) => r.isFirst));
    }
  }
}
