import 'package:flutter/material.dart';

import '../../../components/form_view.dart';
import '../../../models/servico_model.dart';
import 'plantao/calendar_view.dart';
import 'servico_cliente_form.dart';

class ServicoTipoForm extends StatefulWidget {
  final bool editMode;
  Servico servico;

  ServicoTipoForm({super.key, required this.servico, this.editMode = false});

  @override
  ServicoTipoFormState createState() => ServicoTipoFormState();
}

class ServicoTipoFormState extends State<ServicoTipoForm> {
  @override
  Widget build(BuildContext context) {
    return const FormView(
      pageTitle: 'Serviços',
      title: 'Selecione o tipo de serviço',
    );
  }

  void _confirmTipoServico(DateTime datetime) {
    widget.servico.data = datetime.toIso8601String();
    Navigator.push(context, MaterialPageRoute(builder: (context) => ServicoClienteForm(servico: widget.servico)));
  }

  Future<void> _servicoDelegate(String typeService) async {
    if (typeService == 'Plantão') {
      await Navigator.push(context, MaterialPageRoute(builder: (context) => CalendarView(servico: widget.servico)));
    } else {
      await _showDatePicker(context);
    }
  }

  Future<void> _showDatePicker(BuildContext context) async {
    final datetime = await showDatePicker(
      locale: const Locale('pt'),
      helpText: ('Confirme a data'),
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );

    if (datetime != null) {
      _confirmTipoServico(datetime);
    }
  }
}
