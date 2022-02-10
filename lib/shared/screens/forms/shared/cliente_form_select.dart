import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../components/cliente_button.dart';
import '../../../components/empty_state.dart';
import '../../../components/form_view.dart';
import '../../../models/cliente_model.dart';
import '../../../repositories/query_parameters.dart';
import '../../../services/cliente_service.dart';
import '../cliente/cliente_form.dart';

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
  final TextEditingController _filterInputText =
      TextEditingController(text: '');
  Map<String, dynamic> filterParams = {};

  @override
  void initState() {
    if (widget.tipoPessoa != null) {
      filterParams['tipo_pessoa'] = widget.tipoPessoa;
    }
    super.initState();
  }

  @override
  void dispose() {
    _filterInputText.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final customerType =
        widget.tipoPessoa == 'JURIDICA' ? 'hospital' : 'cliente';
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
                        onFieldSubmitted: (_) => _filterFunctionSetState,
                        decoration: InputDecoration(
                            hintText: 'busque por nome',
                            prefixIcon: IconButton(
                              onPressed: _filterFunctionSetState,
                              icon: const Icon(Icons.search),
                            ),
                            suffixIcon: IconButton(
                              onPressed: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => ClienteForm()));
                              },
                              icon: const Icon(Icons.add),
                            )),
                      ))
                    ],
                  ),
                ),
                Expanded(flex: 30, child: listRecentsBuilder(service)),
                const Divider(
                  thickness: 1,
                ),
                Expanded(flex: 70, child: listClientsBuilder(service)),
              ],
            ),
          );
        },
      ),
      title: 'Selecione ou busque o $customerType',
    );
  }

  void _filterFunctionSetState() {
    setState(() {});
  }

  Widget listRecentsBuilder(ClienteService service) {
    return FutureBuilder<List<Cliente>>(
        future: service.fetchRecentes(),
        builder: (context, AsyncSnapshot<List<Cliente>> snapshot) {
          if (snapshot.hasData) {
            final items = snapshot.data;
            if (items.isNotEmpty) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.fromLTRB(25, 20, 25, 0),
                    child: Text(
                      'Mais recentes',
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

  Widget listClientsBuilder(ClienteService service) {
    final params = QueryParameters(params: filterParams);
    return FutureBuilder<List<Cliente>>(
        future: service.searchClientName(_filterInputText.text),
        builder: (context, AsyncSnapshot<List<Cliente>> snapshot) {
          if (snapshot.hasData) {
            final items = snapshot.data;
            if (items.isNotEmpty) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.fromLTRB(25, 20, 25, 0),
                    child: Text(
                      'Outros clientes',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: Colors.black38),
                    ),
                  ),
                  Expanded(
                      child: RefreshIndicator(
                          onRefresh: () async {
                            await service.refresh(params: params);
                          },
                          child: buildClienteButtonList(snapshot, service))),
                ],
              );
            } else {
              return EmptyState(
                message:
                    'Parece que você ainda não cadastrou nenhum cliente. Cadastre algum cliente para começar.',
                onRefresh: () async {
                  await service.refresh(params: params);
                },
              );
            }
          } else {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
        });
  }

  Widget buildClienteButtonList(
      AsyncSnapshot<List<Cliente>> snapshot, ClienteService service) {
    return ListView.separated(
      separatorBuilder: (_, __) => const Divider(thickness: 1),
      itemCount: snapshot.data.length,
      itemBuilder: (BuildContext context, int index) {
        return Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 8),
          child: ClienteButton(
            nome: snapshot.data[index].nome,
            descricao: snapshot.data[index].tipoPessoaDescricao,
            onPressed: () {
              if (widget.onSelected != null) {
                widget.onSelected(snapshot.data[index]);
              }
            },
          ),
        );
      },
    );
  }
}
