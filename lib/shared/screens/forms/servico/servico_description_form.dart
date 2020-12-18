import 'package:caveo/shared/components/form_view.dart';
import 'package:caveo/shared/components/rounded_button.dart';
import 'package:caveo/shared/models/servico_model.dart';
import 'package:caveo/shared/screens/forms/servico/servico_convenio_form.dart';
import 'package:caveo/shared/screens/forms/servico/servico_observacao_form.dart';
import 'package:caveo/shared/screens/forms/servico/servico_paciente_form.dart';
import 'package:caveo/shared/screens/forms/servico/servico_plantao_form.dart';
import 'package:caveo/shared/screens/forms/servico/servico_subtipo_form.dart';
import 'package:caveo/shared/utils/date_format_utils.dart';
import 'package:caveo/shared/utils/tipo_icon_map.dart';
import 'package:flutter/material.dart';

class ServicoDescriptionForm extends StatefulWidget {
  ServicoDescriptionForm({Key key, this.servico}) : super(key: key);
  final Servico servico;
  final title = "Qual o serviço?";
  @override
  ServicoDescriptionFormState createState() => ServicoDescriptionFormState();
}

class ServicoDescriptionFormState extends State<ServicoDescriptionForm> {
  final _formKey = GlobalKey<FormState>();
  final fieldController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return FormView(
      content: Expanded(
        child: Column(
          children: [
            _buildInfoHeader(),
            _buildDescricaoField(),
            Spacer(),
            buildContinueButton()
          ],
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
    Servico tempServico = widget.servico;
    tempServico.descricao = fieldController.text;
    print(tempServico.tipo.toJson());

    switch (widget.servico.tipo.descricao) {
      case "Convênio":
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) =>
                    ServicoPacienteForm(servico: tempServico)));
        break;
      default:
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) =>
                    ServicoObservacaoForm(servico: tempServico)));
    }
  }

  Widget buildContinueButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      child: RoundedButton(
        label: "Continuar",
        onPressed: () {
          submit();
        },
      ),
    );
  }

  Widget _buildInfoHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [_buildDateLabel(), _buildTypeChip()],
          ),
          SizedBox(height: 12.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.servico.cliente.nome,
                style: Theme.of(context).textTheme.bodyText2.copyWith(
                    color: Theme.of(context).textTheme.headline3.color),
              ),
              SizedBox(width: 12.0),
              Flexible(
                child: Text(
                  widget.servico.descricao ?? "",
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyText2.copyWith(
                      color: Theme.of(context).textTheme.headline3.color),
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
        shape: BoxShape.rectangle,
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
              color: Theme.of(context).accentColor,
            ),
            SizedBox(width: 8.0),
            Text(widget.servico.tipo.descricao,
                style: Theme.of(context)
                    .textTheme
                    .bodyText2
                    .copyWith(color: Theme.of(context).accentColor)),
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
          color: Theme.of(context).accentColor,
        ),
        SizedBox(width: 8.0),
        Text(
          DateFormatUtils.dMMMY(widget.servico.data),
          style: Theme.of(context)
              .textTheme
              .bodyText2
              .copyWith(color: Theme.of(context).accentColor),
        )
      ],
    );
  }

  Widget _buildDescricaoField() {
    return Form(
      key: _formKey,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: TextFormField(
            controller: fieldController,
            keyboardType: TextInputType.multiline,
            minLines: 1,
            maxLines: 5),
      ),
    );
  }
}
