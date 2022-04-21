import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../components/empty_state.dart';
import '../../../components/error_state.dart';
import '../../../components/form_view.dart';
import '../../../components/tipo_button.dart';
import '../../../models/servico_model.dart';
import '../../../models/subtipo_model.dart';
import '../../../repositories/query_parameters.dart';
import '../../../services/subtipo_service.dart';
import '../../../utils/tipo_icon_map.dart';

class ServicoSubtipoForm extends StatefulWidget {
  ServicoSubtipoForm({Key key, this.servico}) : super(key: key);
  final Servico servico;
  final String title = 'Selecione o tipo de serviço';

  @override
  ServicoSubtipoFormState createState() => ServicoSubtipoFormState();
}

class ServicoSubtipoFormState extends State<ServicoSubtipoForm> {
  @override
  Widget build(BuildContext context) {
    return FormView(
      pageTitle: 'Serviços',
      content: Consumer<SubtipoService>(
        builder: (_, service, child) {
          return Expanded(child: listBuilder(service));
        },
      ),
      title: widget.title,
    );
  }

  void selected(Subtipo subtipo) {}

  Widget listBuilder(SubtipoService service) {
    QueryParameters params =
        QueryParameters(params: {'tipo': widget.servico.tipo.id});
    return FutureBuilder<List<Subtipo>>(
        future: service.list(params: params),
        builder: (context, AsyncSnapshot<List<Subtipo>> snapshot) {
          if (snapshot.hasData) {
            List<Subtipo> items = snapshot.data;
            if (items.isNotEmpty) {
              return RefreshIndicator(
                onRefresh: () async {
                  await service.refresh(params: params);
                },
                child: _buildTipoButtonList(snapshot, service),
              );
            } else {
              return EmptyState(
                message:
                    'Parece que você ainda não cadastrou nenhum serviço. Cadastre algum serviço para começar.',
                onRefresh: () async {
                  await service.refresh(params: params);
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

  Widget _buildTipoButtonList(
      AsyncSnapshot<List<Subtipo>> snapshot, SubtipoService service) {
    return Padding(
      padding: const EdgeInsets.only(top: 12.0),
      child: ListView.builder(
        itemCount: snapshot.data.length,
        itemBuilder: (BuildContext context, int index) {
          return TipoButton(
            icon: TipoIcons.icon[service.state[index].descricao] ?? TipoIcons.icon['Plantão'],
            descricao: service.state[index].descricao,
            onPressed: () async {
              selected(service.state[index]);
            },
          );
        },
      ),
    );
  }
}
