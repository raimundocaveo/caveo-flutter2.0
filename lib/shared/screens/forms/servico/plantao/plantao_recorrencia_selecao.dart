import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../components/form_view.dart';
import '../../../../components/tipo_button.dart';
import '../../../../models/servico_model.dart';
import '../../../../services/tipo_service.dart';
import '../servico_cliente_form.dart';
import 'plantao_recorrencia_calendar.dart';

class PlantaoRecorrenciaSelecao extends StatefulWidget {
  final Servico servico;
  PlantaoRecorrenciaSelecao({Key key, this.servico}) : super(key: key);

  @override
  PlantaoRecorrenciaSelecaoState createState() => PlantaoRecorrenciaSelecaoState();
}

class PlantaoRecorrenciaSelecaoState extends State<PlantaoRecorrenciaSelecao> {
  @override
  Widget build(BuildContext context) {
    return FormView(
      pageTitle: 'Serviços',
      content: _body(),
      title: 'O evento de repete?',
    );
  }

  Widget _body() {
    return Padding(
      padding: const EdgeInsets.only(top: 18.0),
      child: Column(
        children: [
          TipoButton(
            icon: Icons.check,
            descricao: 'Sim',
            onPressed: () async {
              Navigator.push(context, MaterialPageRoute(builder: (context) => PlantaoRecorrenciaCalendar()));
            },
          ),
          TipoButton(
            icon: Icons.close_rounded,
            descricao: 'Não',
            onPressed: () async {
              await _showDatePicker(context);
            },
          ),
        ],
      ),
    );
  }

  _confirmTipoServico(DateTime datetime) {
    widget.servico.data = datetime.toIso8601String();
    Navigator.push(context, MaterialPageRoute(builder: (context) => ServicoClienteForm(servico: widget.servico)));
  }

  _showDatePicker(BuildContext context) async {
    DateTime datetime = await showDatePicker(
      locale: Locale('pt'),
      helpText: ('Confirme a data'),
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020, 1),
      lastDate: DateTime(2030),
    );

    if (datetime != null) {
      _confirmTipoServico(datetime);
    }
  }
}
