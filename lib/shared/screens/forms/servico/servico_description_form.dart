import 'package:caveo/shared/components/form_view.dart';
import 'package:caveo/shared/icons/caveo_icons_icons.dart';
import 'package:caveo/shared/models/servico_model.dart';
import 'package:caveo/shared/utils/date_format_utils.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ServicoDescriptionForm extends StatefulWidget {
  ServicoDescriptionForm({Key key, this.servico}) : super(key: key);
  final Servico servico;

  @override
  ServicoDescriptionFormState createState() => ServicoDescriptionFormState();
}

class ServicoDescriptionFormState extends State<ServicoDescriptionForm> {
  @override
  Widget build(BuildContext context) {
    return FormView(
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildInfoHeader(),
          _buildDescricaoField(),
        ],
      ),
      title: "Qual o serviço?",
    );
  }

  Widget _buildInfoHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [_buildDateLabel(), _buildTypeChip()],
      ),
    );
  }

  Container _buildTypeChip() {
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
              CaveoIcons.convenio,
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

  Row _buildDateLabel() {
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
    return Container();
  }
}
