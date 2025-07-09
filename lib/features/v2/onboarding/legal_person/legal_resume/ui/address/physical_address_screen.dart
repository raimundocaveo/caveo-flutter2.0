import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:provider/provider.dart';
import 'package:result_command/result_command.dart';
import '../../../../../../../design-system/ui/button.dart';
import '../../../../../../../design-system/ui/text_input/outline_text_input.dart';

import '../../../../../../../shared/services/address/address-service.dart';
import '../../../../data/models/save_answers_request.dart';
import '../../../domain/models/legal_person.dart';
import '../../../domain/validators/physical_address_validator.dart';
import '../../view_models/legal_resume_viewmodel.dart';
import '../widgets/legal_resume_edit_scaffold_widget.dart';

class PhysicalAddressScreen extends StatefulWidget {
  final EnterprisePropertyType enterprisePropertyType;

  const PhysicalAddressScreen({
    super.key,
    required this.enterprisePropertyType,
  });

  @override
  State<PhysicalAddressScreen> createState() => _PhysicalAddressScreenState();
}

class _PhysicalAddressScreenState extends State<PhysicalAddressScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final validator = PhysicalAddressValidator();
  final TextEditingController _zipCodeController = TextEditingController();
  final TextEditingController _streetController = TextEditingController();
  final TextEditingController _numberController = TextEditingController();
  final TextEditingController _complementController = TextEditingController();
  final TextEditingController _neighborhoodController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _stateController = TextEditingController();

  late final LegalResumeViewModel viewModel;

  final cepFormatter = MaskTextInputFormatter(
    mask: '#####-###',
    filter: {'#': RegExp(r'[0-9]')},
  );

  @override
  void initState() {
    super.initState();
    viewModel = Provider.of<LegalResumeViewModel>(context, listen: false);
    viewModel.updateZipCodeCommand.addListener(_listenable);
  }

  void _listenable() {
    if (viewModel.updateZipCodeCommand.isSuccess) {
      final address = viewModel.updateZipCodeCommand.value
          as SuccessCommand<AddressServiceResponse>;

      _streetController.text = address.value.logradouro;
      _neighborhoodController.text = address.value.bairro;
      _cityController.text = address.value.localidade;
      _stateController.text = address.value.estado;
    }
  }

  @override
  void dispose() {
    super.dispose();
    viewModel.updateZipCodeCommand.removeListener(_listenable);
  }

  String? _validateUpdatedZipCode(EnterpriseAddress model, String? zipCode) {
    return validator.byField(
      model.copyWith(zipCode: zipCode ?? ''),
      'zipCode',
    )();
  }

  String? _validateUpdatedStreet(EnterpriseAddress model, String? street) {
    return validator.byField(
      model.copyWith(street: street ?? ''),
      'street',
    )();
  }

  String? _validateUpdatedNumber(EnterpriseAddress model, String? number) {
    return validator.byField(
      model.copyWith(number: number ?? ''),
      'number',
    )();
  }

  String? _validateUpdatedNeighborhood(
      EnterpriseAddress model, String? neighborhood) {
    return validator.byField(
      model.copyWith(neighborhood: neighborhood ?? ''),
      'neighborhood',
    )();
  }

  String? _validateUpdatedCity(EnterpriseAddress model, String? city) {
    return validator.byField(
      model.copyWith(city: city ?? ''),
      'city',
    )();
  }

  String? _validateUpdatedState(EnterpriseAddress model, String? state) {
    return validator.byField(
      model.copyWith(state: state ?? ''),
      'state',
    )();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<LegalResumeViewModel>();

    return LegalResumeEditScaffoldWidget(
      title: 'Confirme o endereço de sua empresa',
      description:
          'O endereço da empresa deve ser igual ao do imóvel descrito no IPTU que você anexou.',
      body: Form(
        autovalidateMode: AutovalidateMode.onUserInteraction,
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListenableBuilder(
                listenable: viewModel.updateZipCodeCommand,
                builder: (context, snapshot) {
                  return OutlineTextInput(
                    keyboardType: TextInputType.number,
                    controller: _zipCodeController,
                    inputFormatters: [cepFormatter],
                    loading: viewModel.updateZipCodeCommand.isRunning,
                    validator: (value) => _validateUpdatedZipCode(
                      viewModel.legalPerson.enterpriseOpeningAddress,
                      value,
                    ),
                    onChanged: (value) {
                      if (value.length == 9) {
                        viewModel.updateZipCodeCommand.execute(value);
                      }
                    },
                    hintText: 'CEP',
                  );
                }),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: OutlineTextInput(
                    controller: _streetController,
                    validator: (value) => _validateUpdatedStreet(
                      viewModel.legalPerson.enterpriseOpeningAddress,
                      value,
                    ),
                    disabled: true,
                    hintText: 'Endereço',
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: OutlineTextInput(
                    keyboardType: TextInputType.number,
                    controller: _numberController,
                    validator: (value) => _validateUpdatedNumber(
                      viewModel.legalPerson.enterpriseOpeningAddress,
                      value,
                    ),
                    hintText: 'Número',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            OutlineTextInput(
              controller: _complementController,
              hintText: 'Complemento (opcional)',
              helperText: 'Como bloco, casa, etc',
            ),
            const SizedBox(height: 16),
            OutlineTextInput(
              controller: _neighborhoodController,
              validator: (value) => _validateUpdatedNeighborhood(
                viewModel.legalPerson.enterpriseOpeningAddress,
                value,
              ),
              hintText: 'Bairro',
              disabled: true,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: OutlineTextInput(
                    controller: _cityController,
                    validator: (value) => _validateUpdatedCity(
                      viewModel.legalPerson.enterpriseOpeningAddress,
                      value,
                    ),
                    disabled: true,
                    hintText: 'Cidade',
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: OutlineTextInput(
                    controller: _stateController,
                    validator: (value) => _validateUpdatedState(
                      viewModel.legalPerson.enterpriseOpeningAddress,
                      value,
                    ),
                    disabled: true,
                    hintText: 'Estado',
                  ),
                ),
              ],
            )
          ],
        ),
      ),
      footer: ListenableBuilder(
          listenable: viewModel.updateZipCodeCommand,
          builder: (context, snapshot) {
            return ButtonWidget(
              text: 'Confirmar',
              isLoading: viewModel.updateZipCodeCommand.isRunning,
              isDisabled: viewModel.updateZipCodeCommand.isRunning,
              onPressed: () {
                final isValid = _formKey.currentState?.validate() ?? false;

                if (isValid) {
                  viewModel.updateEnterpriseAddressType(
                    EnterpriseAddressType.physical,
                  );
                  viewModel.updateEnterpriseOpeningAddress(
                    viewModel.legalPerson.enterpriseOpeningAddress.copyWith(
                      zipCode: _zipCodeController.text,
                      street: _streetController.text,
                      number: _numberController.text,
                      complement: _complementController.text,
                      neighborhood: _neighborhoodController.text,
                      city: _cityController.text,
                      state: _stateController.text,
                      addressType: widget.enterprisePropertyType,
                    ),
                  );
                  Navigator.of(context).popUntil(
                    (route) =>
                        route.settings.name ==
                        '/onboarding/legal_person/legal_resume',
                  );
                }
              },
            );
          }),
    );
  }
}
