import 'package:flutter/material.dart';

import '../../../shared/components/card_button.dart';
import '../../../shared/components/rounded_button.dart';
import '../../../shared/screens/forms/cliente/cliente_form.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/components/search_text_input.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/localize.dart';

abstract class SelectHospitalViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  int get listLenght;

  void onChangedSearchTextInput(String searchedtext);
  String nameHospital(int index);
  String cnpjHospital(int index);
  String documentCompany(int index);

  String abbvrHospital(int index);
}

class SelectHospitalView extends StatelessWidget {
  final SelectHospitalViewModelProtocol viewModel;

  const SelectHospitalView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DefaultNewScaffold(
      title: 'Lista de clientes',
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pushReplacement(context, MaterialPageRoute(
              builder: (context) {
                return const ClienteForm(isJuridicalPerson: true);
              },
            ));
          },
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.end,
            children: const [
              Text('Pular'),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
              ),
            ],
          ),
        ),
      ],
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: AnimatedBuilder(
          animation: viewModel,
          builder: (_, __) {
            if (viewModel.isLoading) return const LoadingPlaceholder();

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 24),
                Text(
                  'Selecione algum existente ou adicione',
                  style: AppFonts.golosTextSemiBold(16, AppColors.blackColor),
                ),
                const SizedBox(height: 32),
                SearchTextInput(
                  onChanged: viewModel.onChangedSearchTextInput,
                  hintText: l10n.searchByNameInputHint,
                ),
                const SizedBox(height: 24),
                Text(
                  'Clientes (${viewModel.listLenght})',
                  style: AppFonts.golosTextMedium(14, AppColors.lightGrey),
                ),
                const SizedBox(height: 24),
                viewModel.listLenght == 0
                    ? Expanded(
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Spacer(),
                              Text(
                                'Não encontrado',
                                style: AppFonts.golosTextMedium(18, AppColors.darkGrey04),
                              ),
                              const SizedBox(height: 20),
                              Text(
                                'Não encontramos o cliente que você queria. Adicione-o caso tenha os dados.',
                                textAlign: TextAlign.center,
                                style: AppFonts.golosTextRegular(14, AppColors.darkGrey02),
                              ),
                              const Spacer(),
                              SafeArea(
                                child: RoundedButton(
                                  flat: true,
                                  label: 'Cadastrar novo cliente',
                                  onPressed: () {
                                    Navigator.push(context, MaterialPageRoute(
                                      builder: (context) {
                                        return const ClienteForm(isJuridicalPerson: true);
                                      },
                                    ));
                                  },
                                  flatBorderColor: AppColors.green,
                                  flatColor: AppColors.green,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : Expanded(
                        child: ListView.builder(
                          itemCount: viewModel.listLenght,
                          itemBuilder: (_, index) {
                            return CardButton(
                              icon: Text(viewModel.abbvrHospital(index)),
                              labelText: viewModel.nameHospital(index),
                              subtitleText: viewModel.cnpjHospital(index),
                              onPressed: () {
                                Navigator.push(context, MaterialPageRoute(
                                  builder: (context) {
                                    return ClienteForm(
                                      isJuridicalPerson: true,
                                      documentCompany: viewModel.documentCompany(index),
                                    );
                                  },
                                ));
                              },
                            );
                          },
                        ),
                      ),
              ],
            );
          },
        ),
      ),
    );
  }
}
