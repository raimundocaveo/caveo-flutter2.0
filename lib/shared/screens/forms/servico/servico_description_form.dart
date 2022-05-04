import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../components/form_view.dart';
import '../../../components/rounded_button.dart';
import '../../../components/suggestion_tag_area_widget.dart';
import '../../../icons/caveo_icons_icons.dart';
import '../../../models/servico_model.dart';
import '../../../services/servico_service.dart';
import '../../../utils/app_text_styles.dart';
import '../../../utils/date_format_utils.dart';
import '../../../utils/string_utils.dart';
import '../../../utils/tipo_icon_map.dart';
import 'servico_observacao_form.dart';
import 'servico_paciente_form.dart';

class ServicoDescriptionForm extends StatefulWidget {
  const ServicoDescriptionForm({Key key, this.servico}) : super(key: key);
  final Servico servico;
  final title = 'Qual o serviço?';

  @override
  ServicoDescriptionFormState createState() => ServicoDescriptionFormState();
}

class ServicoDescriptionFormState extends State<ServicoDescriptionForm> {
  final _formKey = GlobalKey<FormState>();
  final fieldController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return FormView(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      pageTitle: 'Serviços',
      content: Expanded(
        child: Column(
          children: [
            _buildInfoHeader(),
            _buildDescricaoField(),
            _buildSugestionArea(),
            const Spacer(),
          ],
        ),
      ),
      floatingActionButton: Container(
        color: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
        child: RoundedButton(
          label: 'Continuar',
          onPressed: () {
            submit();
          },
        ),
      ),
      title: widget.title,
    );
  }

  @override
  void dispose() {
    fieldController.dispose();
    super.dispose();
  }

  void submit() {
    final tempServico = widget.servico;
    tempServico.descricao = fieldController.text;
    final service = Provider.of<ServicoService>(context, listen: false);
    service.insertSuggestionTag(fieldController.text);

    switch (widget.servico.tipo.descricao) {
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

  Widget _buildSugestionArea() {
    final service = Provider.of<ServicoService>(context, listen: false);
    return widget.title == 'Qual o serviço?'
        ? SuggestionTagAreaWidget(
            textInput: fieldController.text,
            service: service,
            textFieldFunction: (String value) {
              fieldController.text = value;
            },
            removeCheck: () {
              setState(() {});
            },
          )
        : const Spacer();
  }

  Widget _buildInfoHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.circle,
                    size: 16.0,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                  const SizedBox(width: 8.0),
                  Text(
                    DateFormatUtils.dMMMY(widget.servico.data),
                    style: TextStyles.labelTerms.copyWith(color: Theme.of(context).colorScheme.secondary),
                  )
                ],
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.0),
                  color: Colors.grey.shade300,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                  child: Row(
                    children: [
                      Icon(
                        TipoIcons.icon[widget.servico.tipo.descricao],
                        size: 16.0,
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                      const SizedBox(width: 8.0),
                      Text(widget.servico.tipo.descricao,
                          style: TextStyles.labelTerms.copyWith(color: Theme.of(context).colorScheme.secondary)),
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
                StringUtils.getTheFirstTwoWordsOfASentence(widget.servico.cliente.nome, 2),
                style: TextStyles.subtitle2,
              ),
              const SizedBox(width: 12.0),
              Flexible(
                child: Text(
                  widget.servico.descricao ?? '',
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context)
                      .textTheme
                      .bodyText2
                      .copyWith(color: Theme.of(context).textTheme.headline3.color),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDescricaoField() {
    return Form(
      key: _formKey,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14.0),
        child: TextFormField(
          controller: fieldController,
          style: TextStyles.labelTextinput,
          cursorColor: Theme.of(context).primaryColor,
          decoration: InputDecoration(
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Theme.of(context).primaryColor),
            ),
            border: const UnderlineInputBorder(
              borderSide: BorderSide(color: Color(0xff999999)),
            ),
            errorBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Theme.of(context).errorColor),
            ),
            focusedErrorBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Theme.of(context).errorColor),
            ),
          ),
          textInputAction: TextInputAction.done,
          keyboardType: TextInputType.multiline,
          minLines: 1,
        ),
      ),
    );
  }
}
