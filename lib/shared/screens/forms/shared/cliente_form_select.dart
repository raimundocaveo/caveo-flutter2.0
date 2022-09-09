import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../support/styles/application_typography.dart';
import '../../../components/cliente_button.dart';
import '../../../components/empty_state.dart';
import '../../../components/form_view.dart';
import '../../../components/tipo_button.dart';
import '../../../icons/caveo_icons_icons.dart';
import '../../../models/cliente_model.dart';
import '../../../repositories/query_parameters.dart';
import '../../../services/cliente_service.dart';
import '../cliente/cliente_form.dart';

class ClienteFormSelect extends StatefulWidget {
  final bool editMode;
  final String pageTitle;
  final String tipoPessoa;
  final Function(Cliente) onSelected;

  const ClienteFormSelect({Key key, this.pageTitle, this.tipoPessoa, this.onSelected, this.editMode = false})
      : super(key: key);

  @override
  _ClienteFormSelectState createState() => _ClienteFormSelectState();
}

class _ClienteFormSelectState extends State<ClienteFormSelect> {
  final TextEditingController _filterInputText = TextEditingController(text: '');
  Map<String, dynamic> filterParams = {};

  @override
  void initState() {
    if (widget.tipoPessoa != null) {
      filterParams['tipo_pessoa'] = 'TODAS';
    }
    super.initState();
  }

  @override
  void dispose() {
    _filterInputText.dispose();
    super.dispose();
  }

  void _navigationClientForm(bool type) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => ClienteForm(isJuridicalPerson: type)));
  }

  Future get _showDialogTypePerson {
    return showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          contentPadding: const EdgeInsets.symmetric(vertical: 12),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TipoButton(
                descricao: 'Pessoa Jurídica',
                icon: CaveoIcons.clientes,
                onPressed: () => _navigationClientForm(true),
              ),
              const SizedBox(height: 12),
              TipoButton(
                descricao: 'Pessoa Física',
                icon: CaveoIcons.conta,
                onPressed: () => _navigationClientForm(false),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final customerType = widget.tipoPessoa == 'JURIDICA' ? 'hospital' : 'cliente';
    return FormView(
      pageTitle: widget.pageTitle ?? 'Cliente',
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
                          style: ApplicationTypography.labelTextinput,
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
                              onPressed: () => _showDialogTypePerson,
                              icon: const Icon(Icons.add),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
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
                      style: ApplicationTypography.labelBody,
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
                      'Clientes',
                      style: ApplicationTypography.labelBody,
                    ),
                  ),
                  Expanded(
                    child: RefreshIndicator(
                      child: buildClienteButtonList(snapshot, service),
                      onRefresh: () async => service.refresh(params: params),
                    ),
                  ),
                ],
              );
            } else {
              return EmptyState(
                onRefresh: () async => service.refresh(params: params),
                message: 'Parece que você ainda não cadastrou nenhum cliente. Cadastre algum cliente para começar.',
              );
            }
          } else {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
        });
  }

  Widget buildClienteButtonList(AsyncSnapshot<List<Cliente>> snapshot, ClienteService service) {
    return ListView.separated(
      separatorBuilder: (_, __) => const Divider(thickness: 1),
      itemCount: snapshot.data.length,
      itemBuilder: (BuildContext context, int index) {
        return Padding(
          padding: const EdgeInsets.all(8),
          child: ClienteButton(
            nome: snapshot.data[index].name,
            descricao: snapshot.data[index].personKindDescription,
            onPressed: () {
              if (widget.onSelected != null) {
                widget.onSelected(snapshot.data[index]);
              }
              if (widget.editMode) Navigator.pop(context, snapshot.data[index]);
            },
          ),
        );
      },
    );
  }
}
