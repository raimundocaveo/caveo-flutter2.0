import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:provider/provider.dart';

import '../../../../../core/domain/value_object/natural_person_tax_id_value_object.dart';
import '../../../../../design-system/tokens.dart';
import '../../../../../design-system/ui/button.dart';
import '../../../../../design-system/ui/text_input/outline_text_input.dart';
import '../../../../../support/components/default_new_scaffold.dart';
import '../../../../../support/extensions/router_page_up_transition_extension.dart';
import '../../../../../support/extensions/string_validations.dart';
import '../../../../../support/utils/accounting_app_routes.dart';
import '../../../../loading_state/ui/widgets/loading_screen.dart';
import '../../../../payer/ui/data/repository/get_payer_repository.dart';
import '../../view_model/edit_natural_person_payer_viewmodel.dart';
import '../../view_model/natural_person_payer_viewmodel.dart';

class NaturalPersonEditPersonalDataScreen extends StatefulWidget {
  const NaturalPersonEditPersonalDataScreen({super.key});

  @override
  State<NaturalPersonEditPersonalDataScreen> createState() =>
      _NaturalPersonEditPersonalDataScreenState();
}

class _NaturalPersonEditPersonalDataScreenState
    extends State<NaturalPersonEditPersonalDataScreen> {
  final TextEditingController cpfController = TextEditingController();
  final TextEditingController fullNameController = TextEditingController();
  late final PersonalPayerViewModel viewModel;
  late final EditNaturalPersonPayerViewModel editViewModel;
  final formKey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();
    viewModel = context.read<PersonalPayerViewModel>();
    editViewModel = context.read<EditNaturalPersonPayerViewModel>();

    cpfController.text = NaturalPersonTaxIdValueObject.safeCreate(
      viewModel.payerAPIModel?.documentNumber ?? '',
    ).formattedValue;
    fullNameController.text = viewModel.payerAPIModel?.name ?? '';

    editViewModel.editPayerCommand.addListener(_onEditPayerCommandChanged);
  }

  void _onEditPayerCommandChanged() {
    if (editViewModel.editPayerCommand.isSuccess) {
      final payerId = viewModel.payerAPIModel?.id;
      if (payerId == null) return;
      context
          .read<PersonalPayerViewModel>()
          .getNaturalPersonPayerCommand
          .execute(GetPayerRepositoryInput(payerId: payerId.toString()));

      context.read<PersonalPayerViewModel>().pagingController.refresh();
    }
  }

  @override
  void dispose() {
    cpfController.dispose();
    fullNameController.dispose();
    editViewModel.editPayerCommand.removeListener(_onEditPayerCommandChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final payerViewModel = context.watch<EditNaturalPersonPayerViewModel>();
    return Form(
      key: formKey,
      child: DefaultNewScaffold(
        floatingActionButton: AnimatedBuilder(
            animation: payerViewModel.editPayerCommand,
            builder: (context, snapshot) {
              return ButtonWidget(
                text: 'Salvar',
                isLoading: payerViewModel.editPayerCommand.isRunning,
                onPressed: () {
                  final validator = formKey.currentState?.validate() ?? false;
                  if (!validator) {
                    return;
                  }

                  payerViewModel.editPayerCommand.execute(
                    EditPayerParams(
                      payerId: viewModel.payerAPIModel!.id.toString(),
                      name: fullNameController.text,
                      cpf: cpfController.text.removeSpecialCharacters,
                    ),
                    timeout: const Duration(seconds: 10),
                  );

                  Navigator.of(context).push(
                    context.createPageUpTransition(
                      AnimatedBuilder(
                        animation: payerViewModel.editPayerCommand,
                        builder: (context, snapshot) {
                          return LoadingScreen(
                            listenable: payerViewModel.editPayerCommand,
                            command: payerViewModel.editPayerCommand,
                            onCallback: () {
                              Navigator.of(context).popUntil(
                                (route) =>
                                    route.settings.name ==
                                    AccountingAppRoutes.naturalPersonPayerEdit,
                              );
                            },
                            onErrorTitle: 'Erro ao editar cliente',
                            onErrorDescription:
                                'Não foi possível editar o cliente. Tente novamente mais tarde.',
                            onSuccessTitle: 'Cliente editado com sucesso!',
                            onSuccessDescription:
                                'As informações do cliente foram atualizadas com sucesso.',
                          );
                        },
                      ),
                    ),
                  );
                },
              );
            }),
        title: 'Cadastro de cliente',
        body: SingleChildScrollView(
          padding: EdgeInsets.all(Tokens.spacing.s16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              OutlineTextInput(
                label: 'CPF',
                controller: cpfController,
                keyboardType: TextInputType.number,
                validator: (value) {
                  try {
                    NaturalPersonTaxIdValueObject.create(value ?? '');
                    return null;
                  } on ArgumentError catch (e) {
                    return e.message;
                  } on Object {
                    return 'CPF inválido';
                  }
                },
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  MaskTextInputFormatter(
                    mask: '###.###.###-##',
                    filter: {'#': RegExp(r'[0-9]')},
                  )
                ],
              ),
              SizedBox(
                height: Tokens.spacing.s16,
              ),
              OutlineTextInput(
                label: 'Nome completo',
                controller: fullNameController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Nome completo é obrigatório';
                  }

                  return null;
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
