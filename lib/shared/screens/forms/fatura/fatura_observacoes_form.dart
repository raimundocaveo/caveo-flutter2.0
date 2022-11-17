import 'package:flutter/material.dart';

import '../../../../api/routes/client_routes.dart';
import '../../../../features/client_flow/use_cases/update_client_use_case.dart';
import '../../../../support/styles/application_colors.dart';
import '../../../../support/utils/constants.dart';
import '../../../../support/utils/localize.dart';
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
  bool isEnable = true;
  String observacoes = '';
  late TextEditingController textEditingController;
  final _formKey = GlobalKey<FormState>();
  final l10n = Localize.instance.l10n;

  @override
  void initState() {
    super.initState();
    textEditingController = TextEditingController();
    textEditingController.text = widget.fatura.client?.description ?? '';
  }

  BorderSide get _borderSide {
    if (inputCount == Constants.maxCharacterTextField) return const BorderSide(color: ApplicationColors.lightRed);

    return const BorderSide(color: ApplicationColors.baseBlue01);
  }

  @override
  Widget build(BuildContext context) {
    return FormView(
      pageTitle: l10n.invoiceInputTitle,
      isScrollable: true,
      title: l10n.invoiceObservationInputHelper,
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
            showMaxLimit: true,
            maxLines: 6,
            length: Constants.maxCharacterTextField,
            borderSide: _borderSide,
            labelText: l10n.descriptionLabel,
            controller: textEditingController,
            onChange: (_) {
              setState(() {
                inputCount = textEditingController.text.length;
              });
              _formKey.currentState?.save();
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

  void updateClient() {
    final routes = ClientRoutes();
    final useCase = UpdateClientUseCase(routes: routes);

    widget.fatura.client?.description = textEditingController.text;

    final id = int.parse(widget.fatura.client!.id ?? '');

    useCase.execute(
      request: widget.fatura.client!,
      id: id,
      success: (allClients) {
        //  TODO : Proxima sprint
      },
      failure: (error) {
        //  TODO : Proxima sprint
      },
    );
  }

  Widget _buildSubmitButton(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 32),
      child: RoundedButton(
        label: l10n.continueLabel,
        onPressed: () {
          updateClient();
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
