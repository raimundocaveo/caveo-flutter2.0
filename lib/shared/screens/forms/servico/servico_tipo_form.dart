import 'package:caveo/shared/components/empty_state.dart';
import 'package:caveo/shared/components/error_state.dart';
import 'package:caveo/shared/components/form_view.dart';
import 'package:caveo/shared/components/tipo_button.dart';
import 'package:caveo/shared/models/servico_model.dart';
import 'package:caveo/shared/models/tipo_model.dart';
import 'package:caveo/shared/repositories/query_parameters.dart';
import 'package:caveo/shared/screens/forms/servico/servico_cliente_form.dart';
import 'package:caveo/shared/services/tipo_service.dart';
import 'package:caveo/shared/utils/tipo_icon_map.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ServicoTipoForm extends StatefulWidget {
  ServicoTipoForm({Key key}) : super(key: key);

  @override
  ServicoTipoFormState createState() => ServicoTipoFormState();
}

class ServicoTipoFormState extends State<ServicoTipoForm> {
  Servico servico = new Servico();

  @override
  Widget build(BuildContext context) {
    return FormView(
      pageTitle: "Serviços",
      content: Consumer<TipoService>(
        builder: (_, service, child) {
          return Expanded(child: listBuilder(service));
        },
      ),
      title: "Selecione o tipo de serviço",
    );
  }

  Widget listBuilder(TipoService service) {
    return FutureBuilder<List<Tipo>>(
        future: service.list(params: QueryParameters()),
        builder: (context, AsyncSnapshot<List<Tipo>> snapshot) {
          if (snapshot.hasData) {
            List<Tipo> items = service.state;
            if (items.length > 0) {
              return RefreshIndicator(
                onRefresh: () async {
                  await service.refresh();
                },
                child: _buildTipoButtonList(snapshot, service),
              );
            } else {
              return EmptyState(
                message:
                    'Parece que você ainda não cadastrou nenhum serviço. Cadastre algum serviço para começar.',
                onRefresh: () async {
                  await service.refresh();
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
      AsyncSnapshot<List<Tipo>> snapshot, TipoService service) {
    return Padding(
      padding: const EdgeInsets.only(top: 12.0),
      child: ListView.builder(
        itemCount: snapshot.data.length,
        itemBuilder: (BuildContext context, int index) {
          return TipoButton(
            icon: TipoIcons.icon[service.state[index].descricao],
            descricao: service.state[index].descricao,
            onPressed: () async {
              servico.tipo = service.state[index];
              print(servico.toJson());
              await _showDatePicker(context);
            },
          );
        },
      ),
    );
  }

  _confirmTipoServico(DateTime datetime) {
    this.servico.data = datetime.toIso8601String();
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => ServicoClienteForm(servico: this.servico)));
  }

  _showDatePicker(BuildContext context) async {
    DateTime datetime = await showDatePicker(
      locale: Locale('pt'),
      helpText: ("Confirme a data"),
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000, 1),
      lastDate: DateTime.now(),
    );

    if (datetime != null) {
      _confirmTipoServico(datetime);
    }
  }
}
