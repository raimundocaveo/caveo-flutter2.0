import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../support/styles/application_colors.dart';
import '../../../../support/styles/application_typography.dart';
import '../../../../support/styles/decorations/input_decoration_forms.dart';
import '../../../components/form_view.dart';
import '../../../components/rounded_button.dart';
import '../../../components/suggestion_tag_area_widget.dart';
import '../../../icons/caveo_icons_icons.dart';
import '../../../models/servico_model.dart';
import '../../../services/servico_service.dart';
import '../../../utils/date_format_utils.dart';
import '../../../utils/string_utils.dart';
import '../../../utils/tipo_icon_map.dart';
import 'servico_observacao_form.dart';
import 'servico_paciente_form.dart';

class ServicoDescriptionForm extends StatefulWidget {
  final bool editMode;
  final Servico? servico;
  final title = 'Qual o serviço?';

  const ServicoDescriptionForm({super.key, this.servico, this.editMode = false});

  @override
  ServicoDescriptionFormState createState() => ServicoDescriptionFormState();
}

class ServicoDescriptionFormState extends State<ServicoDescriptionForm> {
  final _formKey = GlobalKey<FormState>();
  final fieldController = TextEditingController();

  @override
  void dispose() {
    fieldController.dispose();
    super.dispose();
  }

  Widget get _suggestionAreaWidget {
    if (widget.title == 'Qual o serviço?') {
      return SuggestionTagAreaWidget(
        textInput: fieldController.text,
        service: Provider.of<ServicoService>(context, listen: false),
        textFieldFunction: (String value) {
          fieldController.text = value;
        },
        removeCheck: () {
          setState(() {});
        },
      );
    }
    return const Spacer();
  }

  @override
  Widget build(BuildContext context) {
    return FormView(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      pageTitle: 'Serviços',
      content: Expanded(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.circle, size: 16.0, color: ApplicationColors.baseBlue02),
                          const SizedBox(width: 8.0),
                          Text(
                            DateFormatUtils.dMMMY(widget.servico!.data!) ?? '',
                            style: ApplicationTypography.labelTerms.copyWith(color: ApplicationColors.baseBlue02),
                          )
                        ],
                      ),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: Colors.grey.shade300,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          child: Row(
                            children: [
                              Icon(
                                TipoIcons.icon[widget.servico!.tipo!.description],
                                size: 16,
                                color: ApplicationColors.baseBlue02,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                widget.servico!.tipo!.description!,
                                style: ApplicationTypography.labelTerms.copyWith(color: ApplicationColors.baseBlue02),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12.0),
                  Row(
                    children: [
                      const Icon(CaveoIcons.clientes, size: 18),
                      const SizedBox(width: 4),
                      Text(
                        StringUtils.getTheFirstTwoWordsOfASentence(widget.servico!.cliente!.name!, 2),
                        style: ApplicationTypography.subtitle2,
                      ),
                      const SizedBox(width: 12),
                      Flexible(
                        child: Text(
                          widget.servico!.descricao ?? '',
                          overflow: TextOverflow.ellipsis,
                          style: ApplicationTypography.label,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Form(
              key: _formKey,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14.0),
                child: TextFormField(
                  controller: fieldController,
                  style: ApplicationTypography.labelTextinput,
                  cursorColor: ApplicationColors.baseBlue01,
                  decoration: InputDecorationForms.inputDecorationUnderline,
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) {
                    submit();
                  },
                  keyboardType: TextInputType.multiline,
                  minLines: 1,
                ),
              ),
            ),
            _suggestionAreaWidget,
            const Spacer(),
          ],
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: RoundedButton(
          label: 'Continuar',
          onPressed: submit,
        ),
      ),
      title: widget.title,
    );
  }

  void submit() {
    final tempServico = widget.servico;
    tempServico!.descricao = fieldController.text;
    final service = Provider.of<ServicoService>(context, listen: false);
    service.insertSuggestionTag(fieldController.text);

    if (widget.editMode) {
      Navigator.pop(context, fieldController.text);
    } else {
      switch (widget.servico!.tipo!.description) {
        case 'Convênio':
          Navigator.push(context, MaterialPageRoute(builder: (context) => ServicoPacienteForm(servico: tempServico)));
          break;
        case 'Particular':
          Navigator.push(context, MaterialPageRoute(builder: (context) => ServicoPacienteForm(servico: tempServico)));
          break;
        default:
          Navigator.push(context, MaterialPageRoute(builder: (context) => ServicoObservacaoForm(servico: tempServico)));
      }
    }
  }
}
