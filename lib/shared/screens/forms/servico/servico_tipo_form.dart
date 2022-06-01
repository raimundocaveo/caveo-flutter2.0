import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../components/empty_state.dart';
import '../../../components/error_state.dart';
import '../../../components/form_view.dart';
import '../../../components/tipo_button.dart';
import '../../../models/servico_model.dart';
import '../../../models/tipo_model.dart';
import '../../../repositories/query_parameters.dart';
import '../../../services/tipo_service.dart';
import '../../../utils/tipo_icon_map.dart';
import 'plantao/calendar_view.dart';
import 'servico_cliente_form.dart';

class ServicoTipoForm extends StatefulWidget {
  final bool editMode;
  Servico servico;

  ServicoTipoForm({Key key, this.servico, this.editMode = false}) : super(key: key);

  @override
  ServicoTipoFormState createState() => ServicoTipoFormState();
}

class ServicoTipoFormState extends State<ServicoTipoForm> {
  @override
  Widget build(BuildContext context) {
    return FormView(
      pageTitle: 'Serviços',
      content: Consumer<TipoService>(
        builder: (_, service, child) {
          return Expanded(child: listBuilder(service));
        },
      ),
      title: 'Selecione o tipo de serviço',
    );
  }

  Widget listBuilder(TipoService service) {
    return FutureBuilder<List<Tipo>>(
        future: service.list(params: QueryParameters()),
        builder: (context, AsyncSnapshot<List<Tipo>> snapshot) {
          if (snapshot.hasData) {
            List<Tipo> items = service.state;
            if (items.isNotEmpty) {
              return RefreshIndicator(
                onRefresh: () async {
                  await service.refresh();
                },
                child: _buildTipoButtonList(snapshot, service),
              );
            } else {
              return EmptyState(
                message: 'Parece que você ainda não cadastrou nenhum serviço. Cadastre algum serviço para começar.',
                onRefresh: () async {
                  await service.refresh();
                },
              );
            }
          } else if (snapshot.hasError) {
            return ErrorState.generic(error: snapshot.error);
          } else {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const <Widget>[CircularProgressIndicator()],
            );
          }
        });
  }

  Widget _buildTipoButtonList(AsyncSnapshot<List<Tipo>> snapshot, TipoService service) {
    return Padding(
      padding: const EdgeInsets.only(top: 12.0),
      child: ListView.builder(
        itemCount: snapshot.data.length,
        itemBuilder: (BuildContext context, int index) {
          return TipoButton(
            icon: TipoIcons.icon[service.state[index].descricao],
            descricao: service.state[index].descricao,
            onPressed: () async {
              if (widget.editMode) {
                Navigator.pop(context, service.state[index]);
              } else {
                print('entrou certinho');
                widget.servico ??= Servico();
                widget.servico.tipo = service.state[index];
                _servicoDelegate(service.state[index].descricao);
              }
            },
          );
        },
      ),
    );
  }

  void _confirmTipoServico(DateTime datetime) {
    widget.servico.data = datetime.toIso8601String();
    Navigator.push(context, MaterialPageRoute(builder: (context) => ServicoClienteForm(servico: widget.servico)));
  }

  void _servicoDelegate(String typeService) async {
    if (typeService == 'Plantão') {
      await Navigator.push(context, MaterialPageRoute(builder: (context) => CalendarView(servico: widget.servico)));
    } else {
      await _showDatePicker(context);
    }
  }

  void _showDatePicker(BuildContext context) async {
    final datetime = await showDatePicker(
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
