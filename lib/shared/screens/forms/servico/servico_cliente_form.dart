import 'package:caveo/shared/components/cliente_button.dart';
import 'package:caveo/shared/components/form_view.dart';
import 'package:caveo/shared/models/cliente_model.dart';
import 'package:caveo/shared/models/servico_model.dart';
import 'package:caveo/shared/repositories/query_parameters.dart';
import 'package:caveo/shared/screens/forms/cliente/cliente_form.dart';
import 'package:caveo/shared/screens/forms/servico/servico_description_form.dart';
import 'package:caveo/shared/screens/forms/servico/servico_plantao_form.dart';
import 'package:caveo/shared/services/cliente_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ServicoClienteForm extends StatefulWidget {
  ServicoClienteForm({Key key, this.servico}) : super(key: key);
  final Servico servico;

  @override
  ServicoClienteFormState createState() => ServicoClienteFormState();
}

class ServicoClienteFormState extends State<ServicoClienteForm> {
  @override
  Widget build(BuildContext context) {
    String customerType =
        widget.servico.tipo.tipoPessoa == "FISICA" ? "cliente" : "hospital";
    return FormView(
      content: Consumer<ClienteService>(
        builder: (_, service, child) {
          return Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Row(
                    children: [
                      Flexible(
                          child: TextFormField(
                        decoration: InputDecoration(
                            hintText: "busque por nome",
                            prefixIcon: IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.search),
                            ),
                            suffixIcon: IconButton(
                              onPressed: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => ClienteForm()));
                              },
                              icon: Icon(Icons.add),
                            )),
                      ))
                    ],
                  ),
                ),
                Expanded(child: listBuilder(service)),
              ],
            ),
          );
        },
      ),
      title: "Selecione ou busque o $customerType",
    );
  }

  Widget listBuilder(ClienteService service) {
    QueryParameters params = QueryParameters(
        params: {"tipo_pessoa": widget.servico.tipo.tipoPessoa});
    return FutureBuilder<List<Cliente>>(
        future: service.list(params: params),
        builder: (context, AsyncSnapshot<List<Cliente>> snapshot) {
          if (snapshot.hasData) {
            List<Cliente> items = service.state;
            if (items.length > 0) {
              return RefreshIndicator(
                  onRefresh: () async {
                    await service.refresh(params: params);
                  },
                  child: buildClienteButtonList(snapshot, service));
            } else {
              // return EmptyState();
              return Container();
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

  Widget buildClienteButtonList(
      AsyncSnapshot<List<Cliente>> snapshot, ClienteService service) {
    return Padding(
      padding: const EdgeInsets.only(top: 12.0),
      child: ListView.separated(
        separatorBuilder: (_, __) => Divider(),
        itemCount: snapshot.data.length,
        itemBuilder: (BuildContext context, int index) {
          return ClienteButton(
            nome: service.state[index].nome,
            onPressed: () {
              Servico tempServico = widget.servico;
              tempServico.cliente = service.state[index];
              _confirmCliente(tempServico);
            },
          );
        },
      ),
    );
  }

  _confirmCliente(Servico servico) {
    if (servico.tipo.descricao == "Plantão") {
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => ServicoPlantaoForm(servico: servico)));
    } else {
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => ServicoDescriptionForm(servico: servico)));
    }
  }
}
