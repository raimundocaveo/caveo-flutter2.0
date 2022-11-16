import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../features/client_flow/client_details/client_details_view_controller.dart';
import '../../../../support/styles/application_colors.dart';
import '../../../../support/styles/application_typography.dart';
import '../../../../support/utils/constants.dart';
import '../../../components/form_view.dart';
import '../../../components/rounded_button.dart';
import '../../../models/fatura_model.dart';
import '../../../utils/input.dart';
import 'fatura_resumo_header.dart';
import 'fatura_review.dart';

class FaturaObservacoesForm extends StatefulWidget {
  final Fatura fatura;

  const FaturaObservacoesForm({super.key, required this.fatura});

  @override
  _FaturaObservacoesFormState createState() => _FaturaObservacoesFormState();
}

class _FaturaObservacoesFormState extends State<FaturaObservacoesForm> {
  int inputCount = 0;
  bool isEnable = false;
  String observacoes = '';
  late TextEditingController textEditingController;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    textEditingController = TextEditingController();
    if (widget.fatura.client?.description == null) {
      isEnable = true;
    }
    textEditingController.text = widget.fatura.client?.description ?? '';
  }

  BorderSide get _borderSide {
    if (inputCount == Constants.maxCharacterTextField) return const BorderSide(color: ApplicationColors.lightRed);

    return const BorderSide(color: ApplicationColors.baseBlue01);
  }

  @override
  Widget build(BuildContext context) {
    return FormView(
      pageTitle: 'Faturar',
      isScrollable: true,
      title: 'Digite as observações sobre sua fatura',
      floatingActionButton: _buildSubmitButton(context),
      content: _buildPage(context),
    );
  }

  Widget _buildPage(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Column(
        children: [
          _buildHeader(context),
          const SizedBox(height: 20),
          _buildForm(context),
          OutlinedButton(
            onPressed: () {
              setState(() {
                isEnable = !isEnable;
              });
            },
            style: OutlinedButton.styleFrom(
              fixedSize: const Size.fromHeight(30),
              foregroundColor: ApplicationColors.baseBlue01,
              textStyle: ApplicationTypography.segoeSemiBoldDarkGray(17),
              backgroundColor: ApplicationColors.waterGray02,
              side: BorderSide(color: isEnable ? ApplicationColors.baseBlue01 : ApplicationColors.lightGrey80),
              shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(8))),
            ),
            child: Row(
              children: [
                const Icon(
                  FontAwesomeIcons.pen,
                  color: ApplicationColors.gray,
                  size: 15,
                ),
                const SizedBox(width: 12),
                Text(
                  isEnable ? 'Bloquear edição' : 'Habilitar edição',
                  style: ApplicationTypography.segoeSemiBoldDarkGray(14),
                ),
              ],
            ),
          ),
          OutlinedButton(
            onPressed: () {
              Navigator.pushNamed(
                context,
                ClientDetailsViewController.route,
                arguments: widget.fatura.client,
              );
            },
            style: OutlinedButton.styleFrom(
              fixedSize: const Size.fromHeight(30),
              foregroundColor: ApplicationColors.baseBlue01,
              textStyle: ApplicationTypography.segoeSemiBoldDarkGray(17),
              backgroundColor: ApplicationColors.waterGray02,
              side: const BorderSide(color: ApplicationColors.lightGrey80),
              shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(8))),
            ),
            child: Row(
              children: [
                const Icon(
                  FontAwesomeIcons.pen,
                  color: ApplicationColors.gray,
                  size: 15,
                ),
                const SizedBox(width: 12),
                Text(
                  'Editar observação padrão',
                  style: ApplicationTypography.segoeSemiBoldDarkGray(14),
                ),
              ],
            ),
          ),
          const SizedBox(height: 50),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return FaturaResumoHeader(
      fatura: widget.fatura,
    );
  }

  Widget _buildForm(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          ClearableInput(
            enabled: isEnable,
            showLabel: false,
            showMaxLimit: true,
            maxLines: 6,
            hint: 'Descricão',
            length: Constants.maxCharacterTextField,
            borderSide: _borderSide,
            labelText: 'Descrição',
            controller: textEditingController,
            onChange: () {
              setState(() {
                inputCount = textEditingController.text.length;
              });
              _formKey.currentState!.save();
            },
            onSaved: (String? value) async {
              setState(() {
                observacoes = value!;
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSubmitButton(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 32),
      child: RoundedButton(
        label: 'Continuar',
        onPressed: () {
          _formKey.currentState!.validate();
          _formKey.currentState!.save();
          nextStep(context, observacoes);
        },
      ),
    );
  }

  void nextStep(BuildContext context, String observacoes) {
    final fatura = widget.fatura;
    fatura.observation = observacoes;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FaturaReview(
          fatura: fatura,
        ),
      ),
    );
  }
}
