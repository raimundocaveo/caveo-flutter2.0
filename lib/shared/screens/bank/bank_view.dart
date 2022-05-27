import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../support/components/continue_button.dart';
import '../../../support/styles/decorations/box_decorations.dart';
import '../../../support/styles/decorations/input_decoration_forms.dart';
import '../../components/error_state.dart';
import '../../components/form_view.dart';
import '../../models/bank_data_model.dart';
import '../../models/bank_model.dart';
import '../../services/bank_data_service.dart';
import '../../services/bank_service.dart';
import '../../utils/alert_utils.dart';
import '../../utils/app_text_styles.dart';

class BankView extends StatefulWidget {
  const BankView({Key key}) : super(key: key);

  @override
  State<BankView> createState() => _BankViewState();
}

class _BankViewState extends State<BankView> {
  final TextEditingController _filterInputText = TextEditingController(text: '');
  final TextEditingController _controllerBankNameInput = TextEditingController();
  final TextEditingController _controllerBankAgencyInput = TextEditingController();
  final TextEditingController _controllerBankAccountInput = TextEditingController();
  bool submitProgress = false;

  BankService service;

  @override
  void initState() {
    super.initState();
    service = Provider.of<BankService>(context, listen: false);
  }

  @override
  Widget build(BuildContext context) {
    return FormView(
      pageTitle: 'Dados bancários',
      title: 'Digite os dados da sua conta',
      content: _form,
      floatingActionButton: ContinueButton(
        submitProgress: true,
        onPressed: () {
          _registerBank();
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget get _form {
    return Column(
      children: [
        ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 2.0),
          children: [
            const SizedBox(height: 20),
            TextField(
              readOnly: true,
              onTap: () {
                showModalBottomSheet(
                    context: context,
                    backgroundColor: Colors.transparent,
                    elevation: 32,
                    builder: (_) {
                      return Container(
                        height: 420,
                        decoration: BoxDecorationApp.containerTopRounded,
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const Text(
                                'Selecione o banco que deseja cadastrar.',
                                style: TextStyles.poppinsSemiBoldDark14,
                              ),
                              const SizedBox(height: 10),
                              SizedBox(
                                height: 40,
                                child: TextField(
                                  controller: _filterInputText,
                                  decoration: InputDecorationForms.outlineInputDecoration.copyWith(
                                    hintText: 'Pesquisar',
                                    hintStyle: TextStyles.labelTextinput,
                                    suffixIcon: IconButton(
                                      onPressed: () {},
                                      icon: Icon(Icons.search_sharp),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 10),
                              FutureBuilder<List<BankModel>>(
                                  future: service.searchBankName(_filterInputText.text),
                                  builder: (context, AsyncSnapshot<List<BankModel>> snapshot) {
                                    if (snapshot.hasData) {
                                      final items = snapshot.data;
                                      if (items.isNotEmpty) {
                                        return _buildBanksName(items);
                                      } else {
                                        return const Text('Vazio');
                                      }
                                    } else if (snapshot.hasError) {
                                      return ErrorState.generic(error: snapshot.error);
                                    } else {
                                      return const Padding(
                                        padding: EdgeInsets.only(top: 10),
                                        child: LinearProgressIndicator(),
                                      );
                                    }
                                  }),
                            ],
                          ),
                        ),
                      );
                    });
              },
              controller: _controllerBankNameInput,
              style: TextStyles.label6sp,
              decoration: const InputDecoration(
                hintText: 'Banco',
                suffixIcon: Icon(
                  Icons.arrow_drop_down_sharp,
                  size: 30,
                ),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _controllerBankAgencyInput,
              style: TextStyles.label6sp,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Agência',
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _controllerBankAccountInput,
              style: TextStyles.label6sp,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Conta',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildBanksName(List<BankModel> snapshot) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(top: 12.0),
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: snapshot.length,
          itemBuilder: (BuildContext context, int index) {
            return Padding(
              padding: const EdgeInsets.all(6),
              child: InkWell(
                onTap: () {
                  _controllerBankNameInput.text = snapshot[index].nome;
                },
                child: Text(
                  snapshot[index].nome,
                  style: TextStyles.poppinsSemiBoldDark14,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _registerBank() async {
    final serviceBank = Provider.of<BankDataService>(context, listen: false);

    final dataBank = BankDataModel(
        banco: _controllerBankNameInput.text,
        agencia: _controllerBankAgencyInput.text,
        conta: _controllerBankAccountInput.text);

    if (!submitProgress) {
      setState(() {
        submitProgress = true;
      });
      try {
        final response = await serviceBank.create(dataBank);
        if (response.ok) {
          setState(() {
            submitProgress = false;
          });

          AlertUtils.notifySuccess(context: context, message: 'Serviço registrado com sucesso.');
        }
      } on Exception catch (_) {
        setState(() {
          submitProgress = false;
        });
        AlertUtils.notifyError(context: context);
      }
    }
  }
}
