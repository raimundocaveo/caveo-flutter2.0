import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../support/components/continue_button.dart';
import '../../components/form_view.dart';
import '../../models/bank_data_model.dart';
import '../../services/bank_data_service.dart';
import '../../services/bank_service.dart';
import '../../utils/alert_utils.dart';
import '../../utils/app_text_styles.dart';
import '../menu/profile_page.dart';
import 'widgets/selection_input_widget.dart';

class BankView extends StatefulWidget {
  const BankView({Key key}) : super(key: key);

  @override
  State<BankView> createState() => _BankViewState();
}

class _BankViewState extends State<BankView> {
  String idBank;
  String labelButton;
  BankService serviceBankList;
  BankDataService serviceBankData;
  final TextEditingController _controllerBankAgencyInput = TextEditingController();
  final TextEditingController _controllerBankAccountInput = TextEditingController();
  final TextEditingController _controllerBankNameInput = TextEditingController();

  @override
  void initState() {
    super.initState();
    serviceBankList = Provider.of<BankService>(context, listen: false);
    serviceBankData = Provider.of<BankDataService>(context, listen: false);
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
          future: serviceBankData.getFirstBankAccount(),
          builder: (context, AsyncSnapshot<BankDataModel> snapshot) {
            if (snapshot.hasData) {
              final items = snapshot.data;
              idBank = items.id;
              _controllerBankNameInput.text = items.banco;
              _controllerBankAccountInput.text = items.conta;
              _controllerBankAgencyInput.text = items.agencia;
              if (items.conta != '') {
                labelButton = 'Atualizar';
              }
              if (items != null) {
                return _form;
              } else {
                return Container(
                  padding: const EdgeInsets.only(top: 18),
                  alignment: Alignment.center,
                  child: const Text(
                    'Vazio',
                    style: TextStyles.labelTextinput,
                  ),
                );
              }
            } else if (snapshot.hasError) {
              return _form;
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

  Widget get _form {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 2.0),
            children: [
              const SizedBox(height: 20),
              SelectionInputWidget(
                service: serviceBankList,
                textFieldFunction: (String value) {
                  _controllerBankNameInput.text = value;
                },
                inputTextController: _controllerBankNameInput,
              ),
              const SizedBox(height: 20),
              TextFormField(
                style: TextStyles.label6sp,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Agência',
                ),
                controller: _controllerBankAgencyInput,
              ),
              const SizedBox(height: 20),
              TextFormField(
                style: TextStyles.label6sp,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Conta',
                ),
                controller: _controllerBankAccountInput,
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 18),
            child: ContinueButton(
              submitProgress: true,
              label: labelButton,
              onPressed: () {
                _registerBank();
              },
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _registerBank() async {
    final dataBank = BankDataModel(
      id: idBank,
      banco: _controllerBankNameInput.text,
      agencia: _controllerBankAgencyInput.text,
      conta: _controllerBankAccountInput.text,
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
    await Future.delayed(const Duration(seconds: 2)).then((value) => Navigator.pushAndRemoveUntil(
        context, MaterialPageRoute(builder: (context) => ProfilePage()), (r) => r.isFirst));
  }
}
