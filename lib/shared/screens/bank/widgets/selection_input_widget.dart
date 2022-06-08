import 'package:flutter/material.dart';

import '../../../../support/styles/decorations/box_decorations.dart';
import '../../../../support/styles/decorations/input_decoration_forms.dart';
import '../../../components/error_state.dart';
import '../../../models/bank_model.dart';
import '../../../services/bank_service.dart';
import '../../../utils/app_text_styles.dart';

class SelectionInputWidget extends StatelessWidget {
  final BankService service;
  final Function textFieldFunction;
  final TextEditingController inputTextController;

  final TextEditingController _filterInputTextController = TextEditingController(text: '');

  SelectionInputWidget({Key key, this.service, this.textFieldFunction, this.inputTextController}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextField(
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
                          controller: _filterInputTextController,
                          decoration: InputDecorationForms.outlineInputDecoration.copyWith(
                            hintText: 'Pesquisar',
                            hintStyle: TextStyles.labelTextinput,
                            suffixIcon: IconButton(
                              onPressed: () {},
                              icon: const Icon(Icons.search_sharp),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      FutureBuilder<List<BankModel>>(
                          future: service.searchBankName(_filterInputTextController.text),
                          builder: (context, AsyncSnapshot<List<BankModel>> snapshot) {
                            if (snapshot.hasData) {
                              if (snapshot.data.isNotEmpty) {
                                return Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: 12),
                                    child: ListView.builder(
                                      shrinkWrap: true,
                                      itemCount: snapshot.data.length,
                                      itemBuilder: (BuildContext context, int index) {
                                        return Padding(
                                          padding: const EdgeInsets.all(6),
                                          child: InkWell(
                                            onTap: () {
                                              inputTextController.text = snapshot.data[index].name;
                                              textFieldFunction(snapshot.data[index]);
                                              Navigator.pop(context);
                                            },
                                            child: Text(
                                              snapshot.data[index].name,
                                              style: TextStyles.poppinsSemiBoldDark14,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                );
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
                              return ErrorState.generic(error: snapshot.error);
                            } else {
                              return const Expanded(
                                child: Center(
                                  child: CircularProgressIndicator(),
                                ),
                              );
                            }
                          }),
                    ],
                  ),
                ),
              );
            });
      },
      style: TextStyles.label6sp,
      controller: inputTextController,
      decoration: const InputDecoration(
        hintText: 'Banco',
        suffixIcon: Icon(
          Icons.arrow_drop_down_sharp,
          size: 30,
        ),
      ),
    );
  }
}
