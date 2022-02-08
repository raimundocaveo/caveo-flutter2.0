import 'package:caveo/shared/components/empty_state.dart';
import 'package:caveo/shared/components/error_state.dart';
import 'package:caveo/shared/components/form_view.dart';
import 'package:caveo/shared/components/tipo_button.dart';
import 'package:caveo/shared/models/servico_model.dart';
import 'package:caveo/shared/models/subtipo_model.dart';
import 'package:caveo/shared/repositories/query_parameters.dart';
import 'package:caveo/shared/services/subtipo_service.dart';
import 'package:caveo/shared/utils/tipo_icon_map.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ServicoSubtipoForm extends StatefulWidget {
  ServicoSubtipoForm({Key key, this.servico}) : super(key: key);
  final Servico servico;
  final String title = "Selecione o tipo de serviço";

  @override
  ServicoSubtipoFormState createState() => ServicoSubtipoFormState();
}

class ServicoSubtipoFormState extends State<ServicoSubtipoForm> {
  @override
  Widget build(BuildContext context) {
    return FormView(
      pageTitle: "Serviços",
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
        QueryParameters(params: {"tipo": widget.servico.tipo.id});
    return FutureBuilder<List<Subtipo>>(
        future: service.list(params: params),
        builder: (context, AsyncSnapshot<List<Subtipo>> snapshot) {
          if (snapshot.hasData) {
            List<Subtipo> items = service.state;
            if (items.length > 0) {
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
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[CircularProgressIndicator()],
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
            icon: TipoIcons.icon[service.state[index].descricao],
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
