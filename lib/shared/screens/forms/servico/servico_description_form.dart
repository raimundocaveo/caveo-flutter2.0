import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../components/form_view.dart';
import '../../../components/rounded_button.dart';
import '../../../components/sugestion_tag.dart';
import '../../../models/servico_model.dart';
import '../../../models/servicos/sugestao_servico_model.dart';
import '../../../services/servico_service.dart';
import '../../../utils/app_text_styles.dart';
import '../../../utils/date_format_utils.dart';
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
      pageTitle: 'Serviços',
      content: Expanded(
          child: Column(
        children: [
          _buildInfoHeader(),
          _buildDescricaoField(),
          widget.title == 'Qual o serviço?' ? sugestionBuilder() : Container(),
          const Spacer(),
          buildContinueButton()
        ],
      )),
      title: widget.title,
    );
  }

  @override
  void dispose() {
    fieldController.dispose();
    super.dispose();
  }

  void submit() {
    Servico tempServico = widget.servico;
    tempServico.descricao = fieldController.text;
    ServicoService service = Provider.of<ServicoService>(context, listen: false);
    service.insertSugestionTag(fieldController.text);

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

  Widget buildContinueButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      child: RoundedButton(
        label: 'Continuar',
        onPressed: () {
          submit();
        },
      ),
    );
  }

  Widget _buildInfoHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [_buildDateLabel(), _buildTypeChip()],
          ),
          const SizedBox(height: 12.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.servico.cliente.nome,
                style: TextStyles.subtitle2,
              ),
              const SizedBox(width: 12.0),
              Flexible(
                child: Text(
                  widget.servico.descricao ?? '',
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyText2.copyWith(color: Theme.of(context).textTheme.headline3.color),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTypeChip() {
    return Container(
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
    );
  }

  Widget _buildDateLabel() {
    return Row(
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
              contentPadding: EdgeInsets.only(top: -5, bottom: 0),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Theme.of(context).primaryColor),
              ),
              border: UnderlineInputBorder(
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
            maxLines: 1),
      ),
    );
  }

  Widget sugestionBuilder() {
    ServicoService service = Provider.of<ServicoService>(context, listen: false);
    return Column(
      children: [
        Align(
            alignment: Alignment.bottomLeft,
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Text(
                'Favoritos:',
                style: TextStyles.labelTextinput,
              ),
            )),
        FutureBuilder<List<SugestaoServico>>(
            future: service.fetchAllSugestionServices(),
            builder: (context, AsyncSnapshot<List<SugestaoServico>> snapshot) {
              if (snapshot.hasData) {
                final items = snapshot.data;
                if (items.isNotEmpty) {
                  return RefreshIndicator(
                    onRefresh: () async {
                      await service.fetchAllSugestionServices();
                    },
                    child: _buildSugestionTagList(items, service),
                  );
                } else {
                  return Padding(
                    padding: const EdgeInsets.all(15),
                    child: Text(
                      'Vazio',
                      style: TextStyles.labelDestaque,
                    ),
                  );
                }
              } else if (snapshot.hasError) {
                return Text('Tente novamente mais tarde.');
              } else {
                return Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Text(
                    'Carregando Favoritos..',
                    style: TextStyles.labelDestaque,
                  ),
                );
              }
            }),
      ],
    );
  }

  Widget _buildSugestionTagList(List<SugestaoServico> items, ServicoService service) {
    final tags = items
        .map((e) => SugestionTag(
            textfieldCallback: () {
              fieldController.text = e.name;
              setState(() {});
            },
            removeCheck: () {
              setState(() {});
            },
            service: service,
            favorito: SugestaoServico(e.id, e.name)))
        .toList();
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: tags,
    );
  }
}
