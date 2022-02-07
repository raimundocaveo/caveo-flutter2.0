import 'package:caveo/shared/components/cliente_button.dart';
import 'package:caveo/shared/components/empty_state.dart';
import 'package:caveo/shared/components/form_view.dart';
import 'package:caveo/shared/models/cliente_model.dart';
import 'package:caveo/shared/repositories/query_parameters.dart';
import 'package:caveo/shared/screens/forms/cliente/cliente_form.dart';
import 'package:caveo/shared/services/cliente_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ClienteFormSelect extends StatefulWidget {
  final String pageTitle;
  final String tipoPessoa;
  final Function(Cliente) onSelected;

  const ClienteFormSelect(
      {Key key, this.pageTitle, this.tipoPessoa, this.onSelected})
      : super(key: key);

  @override
  _ClienteFormSelectState createState() => _ClienteFormSelectState();
}

class _ClienteFormSelectState extends State<ClienteFormSelect> {
  TextEditingController _filterInputText = TextEditingController();

  @override
  void dispose() {
    _filterInputText.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String customerType =
        widget.tipoPessoa == "JURIDICA" ? "hospital" : "cliente";
    return FormView(
      pageTitle: widget.pageTitle,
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
                        controller: _filterInputText,
                        textInputAction: TextInputAction.search,
                        onFieldSubmitted: (_) =>
                            _filterFunctionSetState(service),
                        decoration: InputDecoration(
                            hintText: "Busque por nome",
                            prefixIcon: IconButton(
                              onPressed: () => _filterFunctionSetState(service),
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
                Expanded(flex: 28, child: listRecentsBuilder(service)),
                Expanded(flex: 72, child: listBuilder(service)),
              ],
            ),
          );
        },
      ),
      title: "Selecione ou busque o $customerType",
    );
  }

  void _filterFunctionSetState(ClienteService service) {
    setState(() {
      service.filterClientName = _filterInputText.text;
    });
  }

  Widget listRecentsBuilder(ClienteService service) {
    return FutureBuilder<List<Cliente>>(
        future: service.fetchRecentes(),
        builder: (context, AsyncSnapshot<List<Cliente>> snapshot) {
          if (snapshot.hasData) {
            List<Cliente> items = service.state;
            if (items.length > 0) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(25, 20, 25, 0),
                    child: Text(
                      'Recentes:',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: Colors.black38),
                    ),
                  ),
                  Expanded(child: buildClienteButtonList(snapshot, service)),
                ],
              );
            }
          }
          return Container();
        });
  }

  Widget listBuilder(ClienteService service) {
    Map<String, dynamic> filterParams = {};

    if (widget.tipoPessoa != null) {
      filterParams['tipo_pessoa'] = widget.tipoPessoa;
    }

    QueryParameters params = QueryParameters(params: filterParams);
    return FutureBuilder<List<Cliente>>(
        future: service.searchClientName(),
        builder: (context, AsyncSnapshot<List<Cliente>> snapshot) {
          if (snapshot.hasData) {
            List<Cliente> items = snapshot.data;
            if (items.length > 0) {
              return RefreshIndicator(
                  onRefresh: () async {
                    await service.refresh(params: params);
                  },
                  child: buildClienteButtonList(snapshot, service));
            } else {
              return EmptyState(
                message:
                    'Parece que você ainda não cadastrou nenhum cliente. Cadastre algum cliente para começar.',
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

  Widget buildClienteButtonList(
      AsyncSnapshot<List<Cliente>> snapshot, ClienteService service) {
    return Padding(
      padding: const EdgeInsets.only(top: 6.0),
      child: ListView.separated(
        separatorBuilder: (_, __) => Divider(),
        itemCount: snapshot.data.length,
        itemBuilder: (BuildContext context, int index) {
          return ClienteButton(
            nome: snapshot.data[index].nome, // + snapshot.data[index].id
            descricao: snapshot.data[index].tipoPessoaDescricao,
            onPressed: () {
              if (widget.onSelected != null) {
                widget.onSelected(snapshot.data[index]);
              }
            },
          );
        },
      ),
    );
  }
}
