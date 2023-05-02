import 'package:flutter/material.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/styles/decorations/box_decorations.dart';
import '../../../../support/styles/decorations/input_decoration_forms.dart';
import '../../../components/error_state.dart';
import '../../../models/bank_model.dart';
import '../../../services/bank_service.dart';

class SelectionInputWidget extends StatelessWidget {
  final BankService? service;
  final Function? textFieldFunction;
  final TextEditingController? inputTextController;

  final TextEditingController _filterInputTextController = TextEditingController(text: '');

  SelectionInputWidget({super.key, this.service, this.textFieldFunction, this.inputTextController});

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
              height: 520,
              decoration: BoxDecorationApp.containerTopRounded,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Selecione o banco que deseja cadastrar.',
                      style: AppFonts.golosTextMedium(14, AppColors.darkGrey),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 40,
                      child: TextField(
                        controller: _filterInputTextController,
                        decoration: InputDecorationForms.outlineInputDecoration.copyWith(
                          hintText: 'Pesquisar',
                          hintStyle: AppFonts.golosTextRegular(18, AppColors.waterGrey03),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    FutureBuilder<List<BankModel>>(
                      future: service!.searchBankName(_filterInputTextController.text),
                      builder: (context, AsyncSnapshot<List<BankModel>> snapshot) {
                        if (snapshot.hasData) {
                          if (snapshot.data!.isNotEmpty) {
                            return Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(top: 12),
                                child: ListView.builder(
                                  shrinkWrap: true,
                                  itemCount: snapshot.data!.length,
                                  itemBuilder: (BuildContext context, int index) {
                                    return Padding(
                                      padding: const EdgeInsets.all(6),
                                      child: InkWell(
                                        onTap: () {
                                          inputTextController!.text = snapshot.data![index].name!;
                                          textFieldFunction!(snapshot.data![index]);
                                          Navigator.pop(context);
                                        },
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Text(
                                                snapshot.data![index].code!,
                                                style: AppFonts.golosTextMedium(14, AppColors.darkGrey),
                                                textAlign: TextAlign.left,
                                              ),
                                            ),
                                            Expanded(
                                              flex: 5,
                                              child: Text(
                                                snapshot.data![index].name!,
                                                style: AppFonts.golosTextMedium(14, AppColors.darkGrey),
                                              ),
                                            ),
                                          ],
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
                              child: Text(
                                'Vazio',
                                style: AppFonts.golosTextRegular(18, AppColors.waterGrey03),
                              ),
                            );
                          }
                        } else if (snapshot.hasError) {
                          return ErrorState.generic(error: snapshot.error!);
                        } else {
                          return const Expanded(
                            child: Center(
                              child: CircularProgressIndicator(),
                            ),
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
      style: AppFonts.golosTextRegular(16, AppColors.lightGrey01),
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
