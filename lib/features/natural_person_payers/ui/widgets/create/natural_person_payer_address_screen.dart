import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:provider/provider.dart';
import 'package:result_command/result_command.dart';
import '../../../../../design-system/tokens.dart';
import '../../../../../design-system/ui/button.dart';
import '../../../../../design-system/ui/text_input/outline_text_input.dart';
import '../../../../../shared/services/address/address_service.dart';
import '../../../../../support/components/default_new_scaffold.dart';
import '../../../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../../../support/utils/app_routes.dart';
import '../../../../../support/utils/constants.dart';
import '../../../validator/natural_person_payer_form_validator_raw.dart';
import '../../model/natural_person_payer_form_raw.dart';
import '../../view_model/create_natural_person_payer_viewmodel.dart';

class NaturalPersonPayerAddressScreen extends StatefulWidget {
  const NaturalPersonPayerAddressScreen({
    super.key,
  });

  @override
  State<NaturalPersonPayerAddressScreen> createState() =>
      _NaturalPersonPayerAddressScreenState();
}

class _NaturalPersonPayerAddressScreenState
    extends State<NaturalPersonPayerAddressScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final validator = NaturalPersonPayerFormValidatorRaw();
  final TextEditingController _zipCodeController = TextEditingController();
  final TextEditingController _streetController = TextEditingController();
  final TextEditingController _numberController = TextEditingController();
  final TextEditingController _complementController = TextEditingController();
  final TextEditingController _neighborhoodController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _stateController = TextEditingController();
  late CreateNaturalPersonPayerViewModel viewModel;

  final cepFormatter = MaskTextInputFormatter(
    mask: '#####-###',
    filter: {'#': RegExp(r'[0-9]')},
  );

  @override
  void initState() {
    super.initState();
    viewModel =
        Provider.of<CreateNaturalPersonPayerViewModel>(context, listen: false);
    viewModel.updateZipCodeCommand.addListener(_listenable);
    viewModel.confirmDataCommand.addListener(_createPersonalPayerListener);

    _formKey.currentState?.reset();

    WidgetsBinding.instance.addPostFrameCallback(
      (_) {
        final address = viewModel.formEntityRaw.address;

        _zipCodeController.text = address.zipCode;
        _streetController.text = address.street;
        _numberController.text = address.number;
        _complementController.text = address.complement ?? '';
        _neighborhoodController.text = address.neighborhood;
        _cityController.text = address.city;
        _stateController.text = address.state;
      },
    );
  }

  void _createPersonalPayerListener() {
    if (viewModel.confirmDataCommand.value.isSuccess) {
      Navigator.of(context).pushNamed(AppRoutes.naturalPersonPayerResume);
    }

    if (viewModel.confirmDataCommand.value.isFailure) {
      final error = viewModel.confirmDataCommand.value as FailureCommand;
      return showDefaultBottomSheet(
        context: context,
        title: 'Erro ao criar pagador',
        iconPath: Constants.icRedClosePath,
        message: error.error.toString(),
        cancelButtonLabel: 'Fechar',
        onTapCancelButton: context.pop,
        height: 350,
      );
    }
  }

  void _listenable() {
    if (viewModel.updateZipCodeCommand.value.isSuccess) {
      final address = viewModel.updateZipCodeCommand.value
          as SuccessCommand<AddressServiceResponse>;

      _streetController.text = address.value.logradouro;
      _neighborhoodController.text = address.value.bairro;
      _cityController.text = address.value.localidade;
      _stateController.text = address.value.uf;
    }
  }

  @override
  void dispose() {
    _zipCodeController.dispose();
    _streetController.dispose();
    _numberController.dispose();
    _complementController.dispose();
    _neighborhoodController.dispose();
    _cityController.dispose();
    _stateController.dispose();

    viewModel.updateZipCodeCommand.removeListener(_listenable);
    viewModel.confirmDataCommand.removeListener(_createPersonalPayerListener);
    super.dispose();
  }

  String? _validateUpdatedZipCode(
      NaturalPersonPayerFormEntityRaw model, String? zipCode) {
    return validator.byField(
      model.copyWith(
        address: model.address.copyWith(
          zipCode: zipCode ?? '',
        ),
      ),
      'zipCode',
    )();
  }

  String? _validateUpdatedStreet(
      NaturalPersonPayerFormEntityRaw model, String? street) {
    return validator.byField(
      model.copyWith(
        address: model.address.copyWith(
          street: street ?? '',
        ),
      ),
      'street',
    )();
  }

  String? _validateUpdatedNumber(
      NaturalPersonPayerFormEntityRaw model, String? number) {
    return validator.byField(
      model.copyWith(
        address: model.address.copyWith(
          number: number,
        ),
      ),
      'number',
    )();
  }

  String? _validateUpdatedNeighborhood(
      NaturalPersonPayerFormEntityRaw model, String? neighborhood) {
    return validator.byField(
      model.copyWith(
        address: model.address.copyWith(
          neighborhood: neighborhood ?? '',
        ),
      ),
      'neighborhood',
    )();
  }

  String? _validateUpdatedCity(
      NaturalPersonPayerFormEntityRaw model, String? city) {
    return validator.byField(
      model.copyWith(
        address: model.address.copyWith(
          city: city ?? '',
        ),
      ),
      'city',
    )();
  }

  String? _validateUpdatedState(
      NaturalPersonPayerFormEntityRaw model, String? state) {
    return validator.byField(
      model.copyWith(
        address: model.address.copyWith(
          state: state ?? '',
        ),
      ),
      'state',
    )();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<CreateNaturalPersonPayerViewModel>();

    return DefaultNewScaffold(
      title: '',
      body: SingleChildScrollView(
        reverse: true,
        padding: EdgeInsets.only(
          left: Tokens.spacing.s20,
          right: Tokens.spacing.s20,
          top: Tokens.spacing.s20,
          bottom: MediaQuery.of(context).viewInsets.bottom + Tokens.spacing.s20,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Informe o endereço do cliente',
                style: Tokens.typography.heading02Medium.copyWith(
                  color: Tokens.colors.neutralDark.s700,
                ),
              ),
              SizedBox(
                height: Tokens.spacing.s16,
              ),
              ListenableBuilder(
                  listenable: viewModel.updateZipCodeCommand,
                  builder: (context, snapshot) {
                    return OutlineTextInput(
                      keyboardType: TextInputType.number,
                      controller: _zipCodeController,
                      inputFormatters: [cepFormatter],
                      loading: viewModel.updateZipCodeCommand.value.isRunning,
                      validator: (value) => _validateUpdatedZipCode(
                        viewModel.formEntityRaw,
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
              SizedBox(height: Tokens.spacing.s16),
              Row(
                children: [
                  Expanded(
                    child: OutlineTextInput(
                      controller: _streetController,
                      keyboardType: TextInputType.streetAddress,
                      validator: (value) => _validateUpdatedStreet(
                        viewModel.formEntityRaw,
                        value,
                      ),
                      disabled: true,
                      hintText: 'Endereço',
                    ),
                  ),
                ],
              ),
              SizedBox(height: Tokens.spacing.s16),
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: OutlineTextInput(
                      keyboardType: TextInputType.number,
                      controller: _numberController,
                      validator: (value) => _validateUpdatedNumber(
                        viewModel.formEntityRaw,
                        value,
                      ),
                      hintText: 'Número',
                    ),
                  ),
                  SizedBox(width: Tokens.spacing.s16),
                  Expanded(
                    flex: 3,
                    child: OutlineTextInput(
                      controller: _complementController,
                      hintText: 'Complemento (opcional)',
                    ),
                  ),
                ],
              ),
              SizedBox(height: Tokens.spacing.s16),
              OutlineTextInput(
                controller: _neighborhoodController,
                validator: (value) => _validateUpdatedNeighborhood(
                  viewModel.formEntityRaw,
                  value,
                ),
                hintText: 'Bairro',
                disabled: true,
              ),
              SizedBox(height: Tokens.spacing.s16),
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: OutlineTextInput(
                      controller: _cityController,
                      validator: (value) => _validateUpdatedCity(
                        viewModel.formEntityRaw,
                        value,
                      ),
                      disabled: true,
                      hintText: 'Cidade',
                    ),
                  ),
                  SizedBox(width: Tokens.spacing.s16),
                  Expanded(
                    child: OutlineTextInput(
                      controller: _stateController,
                      validator: (value) => _validateUpdatedState(
                        viewModel.formEntityRaw,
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
      ),
      floatingActionButton: ListenableBuilder(
          listenable: viewModel.updateZipCodeCommand,
          builder: (context, snapshot) {
            return ButtonWidget(
              text: 'Confirmar',
              isLoading: viewModel.updateZipCodeCommand.value.isRunning,
              isDisabled: viewModel.updateZipCodeCommand.value.isRunning,
              onPressed: () {
                final formIsValid = _formKey.currentState?.validate() ?? false;

                if (!formIsValid) {
                  return;
                }

                viewModel.updateAddress(
                  viewModel.formEntityRaw.copyWith(
                    address: viewModel.formEntityRaw.address.copyWith(
                      zipCode: _zipCodeController.text,
                      street: _streetController.text,
                      number: _numberController.text,
                      complement: _complementController.text,
                      neighborhood: _neighborhoodController.text,
                      city: _cityController.text,
                      state: _stateController.text,
                    ),
                  ),
                );

                viewModel.confirmDataCommand.execute();
              },
            );
          }),
    );
  }
}
