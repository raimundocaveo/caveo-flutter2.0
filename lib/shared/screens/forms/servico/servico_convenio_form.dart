import 'package:caveo/shared/components/cliente_button.dart';
import 'package:caveo/shared/components/empty_state.dart';
import 'package:caveo/shared/components/form_view.dart';
import 'package:caveo/shared/models/servico_model.dart';
import 'package:caveo/shared/models/subtipo_model.dart';
import 'package:caveo/shared/repositories/query_parameters.dart';
import 'package:caveo/shared/screens/forms/servico/servico_observacao_form.dart';
import 'package:caveo/shared/services/subtipo_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ServicoConvenioForm extends StatefulWidget {
  ServicoConvenioForm({Key key, this.servico}) : super(key: key);
  final Servico servico;
  final String title = "Qual o plano de saúde?";

  @override
  ServicoConvenioFormState createState() => ServicoConvenioFormState();
}

class ServicoConvenioFormState extends State<ServicoConvenioForm> {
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

  void selected(Subtipo subtipo) {
    Servico tempServico = widget.servico;
    tempServico.subtipo = subtipo;
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => ServicoObservacaoForm(servico: tempServico)));
  }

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
                  child: buildSubtipoButtonList(snapshot, service));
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
            // return ErrorState();
            return Container();
          } else {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[CircularProgressIndicator()],
            );
          }
        });
  }

  Widget buildSubtipoButtonList(
      AsyncSnapshot<List<Subtipo>> snapshot, SubtipoService service) {
    return Padding(
      padding: const EdgeInsets.only(top: 12.0),
      child: ListView.separated(
        separatorBuilder: (_, __) => Divider(),
        itemCount: snapshot.data.length,
        itemBuilder: (BuildContext context, int index) {
          return ClienteButton(
            nome: service.state[index].descricao,
            onPressed: () {
              selected(service.state[index]);
            },
          );
        },
      ),
    );
  }
}
