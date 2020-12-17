import 'package:caveo/shared/components/form_view.dart';
import 'package:caveo/shared/components/rounded_button.dart';
import 'package:caveo/shared/models/servico_model.dart';
import 'package:caveo/shared/utils/date_format_utils.dart';
import 'package:caveo/shared/utils/tipo_icon_map.dart';
import 'package:flutter/material.dart';

class ServicoReview extends StatefulWidget {
  ServicoReview({Key key, this.servico}) : super(key: key);
  final Servico servico;

  @override
  ServicoReviewState createState() => ServicoReviewState();
}

class ServicoReviewState extends State<ServicoReview> {
  @override
  Widget build(BuildContext context) {
    return FormView(
      title: "Resumo",
      content: Expanded(
        child: Column(
          children: [
            _buildReviewHeader(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Divider(),
            ),
            _buildReviewBody(),
            Spacer(),
            _buildContinueButton()
          ],
        ),
      ),
    );
  }

  void submit() {
    print("submit!");
  }

  Widget _buildContinueButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      child: RoundedButton(
        label: "Registrar",
        onPressed: () {
          submit();
        },
      ),
    );
  }

  Widget _buildReviewBody() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildReviewItem(
              title: widget.servico.tipo.tipoPessoa == "FISICA"
                  ? "Paciente"
                  : "Hospital",
              value: widget.servico.cliente.nome),
          SizedBox(height: 16.0),
          _buildReviewItem(title: "Serviço", value: widget.servico.descricao),
          SizedBox(height: 16.0),
          _buildReviewItem(
              title: "Observações", value: widget.servico.observacoes)
        ],
      ),
    );
  }

  Widget _buildReviewHeader() {
    return Padding(
      padding: const EdgeInsets.only(
          left: 16.0, right: 16.0, top: 16.0, bottom: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Flexible(
                child: _buildReviewItem(
                    title: "Data",
                    value: DateFormatUtils.dMMMY(widget.servico.data)),
              ),
              SizedBox(width: 36.0),
              Flexible(
                child: _buildReviewItem(
                    title: "Tipo de serviço",
                    value: widget.servico.tipo.descricao,
                    icon: TipoIcons.icon[widget.servico.tipo.descricao]),
              )
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildReviewItem({String title, String value, IconData icon}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.caption),
          SizedBox(height: 8.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              ..._buildRowIcon(icon),
              Flexible(
                child:
                    Text(value, style: Theme.of(context).textTheme.bodyText2),
              ),
            ],
          ),
        ],
      ),
    );
  }

  List<Widget> _buildRowIcon(IconData icon) {
    if (icon != null) {
      return [
        Icon(
          icon,
          size: 16.0,
          color: Theme.of(context).textTheme.bodyText2.color,
        ),
        SizedBox(width: 8.0)
      ];
    }
    return [];
  }
}
