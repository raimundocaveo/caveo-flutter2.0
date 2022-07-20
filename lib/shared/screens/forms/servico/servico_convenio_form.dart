import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../components/cliente_button.dart';
import '../../../components/empty_state.dart';
import '../../../components/form_view.dart';
import '../../../models/servico_model.dart';
import '../../../models/subtipo_model.dart';
import '../../../repositories/query_parameters.dart';
import '../../../services/subtipo_service.dart';
import 'servico_observacao_form.dart';

class ServicoConvenioForm extends StatefulWidget {
  const ServicoConvenioForm({Key key, this.servico}) : super(key: key);
  final Servico servico;
  final String title = 'Qual o plano de saúde?';

  @override
  ServicoConvenioFormState createState() => ServicoConvenioFormState();
}

class ServicoConvenioFormState extends State<ServicoConvenioForm> {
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

  void selected(Subtipo subtipo) {
    final tempServico = widget.servico;
    tempServico.subtipo = subtipo;
    Navigator.push(context, MaterialPageRoute(builder: (context) => ServicoObservacaoForm(servico: tempServico)));
  }

  Widget listBuilder(SubtipoService service) {
    final params = QueryParameters(params: {'type': widget.servico.tipo.id});

    return FutureBuilder<List<Subtipo>>(
        future: service.list(params: params),
        builder: (context, AsyncSnapshot<List<Subtipo>> snapshot) {
          if (snapshot.hasData) {
            final items = service.state;

            if (items.isNotEmpty) {
              return RefreshIndicator(
                child: buildSubtipoButtonList(snapshot, service),
                onRefresh: () async => service.refresh(params: params),
              );
            } else {
              return EmptyState(
                onRefresh: () async => service.refresh(params: params),
                message: 'Parece que você ainda não cadastrou nenhum serviço. Cadastre algum serviço para começar.',
              );
            }
          } else if (snapshot.hasError) {
            // return ErrorState();
            return const Center(
              child: Text('Erro'),
            );
          } else {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const <Widget>[CircularProgressIndicator()],
            );
          }
        });
  }

  Widget buildSubtipoButtonList(AsyncSnapshot<List<Subtipo>> snapshot, SubtipoService service) {
    return Padding(
      padding: const EdgeInsets.only(top: 12.0),
      child: ListView.separated(
        separatorBuilder: (_, __) => const Divider(),
        itemCount: snapshot.data.length,
        itemBuilder: (BuildContext context, int index) {
          return ClienteButton(
            nome: service.state[index].description,
            onPressed: () {
              selected(service.state[index]);
            },
          );
        },
      ),
    );
  }
}
