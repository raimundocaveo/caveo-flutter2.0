import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../support/styles/application_typography.dart';
import '../../../support/utils/event_trigger.dart';
import '../../components/cliente_button.dart';
import '../../components/empty_state.dart';
import '../../components/tipo_button.dart';
import '../../icons/caveo_icons_icons.dart';
import '../../models/cliente_model.dart';
import '../../services/cliente_service.dart';
import '../../utils/gradients.dart';
import '../forms/cliente/cliente_form.dart';
import 'cliente_detail.dart';

class ClientesList extends StatefulWidget {
  final Map<String, dynamic> filterParams;

  const ClientesList({Key key, this.filterParams}) : super(key: key);

  @override
  ClientesListState createState() => ClientesListState();
}

class ClientesListState extends State<ClientesList> with TickerProviderStateMixin {
  @override
  void initState() {
    EventTrigger.triggerEvent(event: Event.visualizou_clientes);
    super.initState();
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
    return Scaffold(
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(top: 12.0),
        child: FloatingActionButton(
          child: const Icon(Icons.add),
          backgroundColor: Theme.of(context).primaryColor,
          onPressed: () => _showDialogTypePerson,
        ),
      ),
      appBar: AppBar(
        centerTitle: true,
        flexibleSpace: Container(
          decoration: CaveoGradients.baseGradient(context),
        ),
        title: const Text('Clientes', style: ApplicationTypography.appbarText),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Consumer<ClienteService>(
            builder: (_, service, child) {
              return Expanded(
                child: FutureBuilder<List<Cliente>>(
                  future: service.fetchAllClient(),
                  builder: (context, AsyncSnapshot<List<Cliente>> snapshot) {
                    if (snapshot.hasData) {
                      final items = snapshot.data;
                      if (items.isNotEmpty) {
                        return RefreshIndicator(
                          onRefresh: () async {
                            await service.fetchAllClient();
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(top: 12.0),
                            child: ListView.separated(
                              separatorBuilder: (_, __) => const Divider(),
                              itemCount: snapshot.data.length,
                              itemBuilder: (BuildContext context, int index) {
                                return ClienteButton(
                                  nome: snapshot.data[index].name,
                                  descricao: snapshot.data[index].personKindDescription,
                                  onPressed: () {
                                    onClienteSelected(snapshot.data[index]);
                                  },
                                );
                              },
                            ),
                          ),
                        );
                      } else {
                        return EmptyState(
                          message:
                              'Parece que você ainda não cadastrou nenhum cliente. Cadastre algum cliente para começar.',
                          onRefresh: () async {
                            await service.fetchAllClient();
                          },
                        );
                      }
                    } else if (snapshot.hasError) {
                      return const Center(
                        child: Text('FALHA'),
                      );
                    } else {
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const <Widget>[CircularProgressIndicator()],
                      );
                    }
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  void onClienteSelected(Cliente cliente) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ClienteDetail(cliente: cliente),
      ),
    );
  }
}
