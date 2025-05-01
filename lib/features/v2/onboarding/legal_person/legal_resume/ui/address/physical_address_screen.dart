import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:provider/provider.dart';
import '../../../../../../../design-system/ui/button.dart';
import '../../../../../../../design-system/ui/text_input/outline_text_input.dart';

import '../../../domain/models/legal_person.dart';
import '../../../domain/validators/physical_address_validator.dart';
import '../../view_models/legal_resume_viewmodel.dart';
import '../widgets/legal_resume_edit_scaffold_widget.dart';

class PhysicalAddressScreen extends StatefulWidget {
  const PhysicalAddressScreen({
    super.key,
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

  final cepFormatter = MaskTextInputFormatter(
    mask: '#####-###',
    filter: {'#': RegExp(r'[0-9]')},
  );

  @override
  void initState() {
    super.initState();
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
      title: 'Endereço do responsável pela empresa',
      body: Form(
        // autovalidateMode: AutovalidateMode.onUserInteraction,
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            OutlineTextInput(
              controller: _zipCodeController,
              inputFormatters: [cepFormatter],
              validator: (value) => _validateUpdatedZipCode(
                viewModel.legalPerson.enterpriseOpeningAddress,
                value,
              ),
              hintText: 'CEP',
            ),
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
                    hintText: 'Endereço',
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: OutlineTextInput(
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
                    hintText: 'Estado',
                  ),
                ),
              ],
            )
          ],
        ),
      ),
      footer: ButtonWidget(
        text: 'Confirmar',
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
              ),
            );
            Navigator.of(context).popUntil(
              (route) =>
                  route.settings.name ==
                  '/onboarding/legal_person/legal_resume',
            );
          }
        },
      ),
    );
  }
}
