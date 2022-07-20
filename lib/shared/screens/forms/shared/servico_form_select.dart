import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../components/empty_state.dart';
import '../../../components/form_view.dart';
import '../../../components/rounded_button.dart';
import '../../../components/servico_checkbox_button.dart';
import '../../../components/toast.dart';
import '../../../models/servico_model.dart';
import '../../../repositories/query_parameters.dart';
import '../../../services/servico_por_status_service.dart';

class ServicoFormSelect extends StatefulWidget {
  final String pageTitle;
  final Widget floatingActionButton;
  final FloatingActionButtonLocation floatingActionButtonLocation;
  final Function(Servico) onSelected;
  final Function(List<Servico>) onSubmit;
  final QueryParameters queryParams;
  final Widget child;

  const ServicoFormSelect(
      {Key key,
      this.child,
      this.queryParams,
      this.pageTitle,
      this.floatingActionButton,
      this.floatingActionButtonLocation,
      this.onSelected,
      this.onSubmit})
      : super(key: key);

  @override
  _ServicoFormSelectState createState() => _ServicoFormSelectState();
}

class _ServicoFormSelectState extends State<ServicoFormSelect> {
  List<Servico> selected = [];
  Future listServices;

  @override
  void initState() {
    super.initState();
    final service = Provider.of<ServicoPorStatusService>(context, listen: false);
    listServices = service.list(params: widget.queryParams ?? QueryParameters());
  }

  @override
  Widget build(BuildContext context) {
    final childWidget = widget.child ?? Container();
    return FormView(
      pageTitle: widget.pageTitle,
      floatingActionButton: _buildFloatingActionButton(context),
      floatingActionButtonLocation: widget.floatingActionButtonLocation,
      content: Consumer<ServicoPorStatusService>(
        builder: (_, service, child) {
          return Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                childWidget,
                Expanded(child: listBuilder(service)),
                _buildFixedActionButton(),
              ],
            ),
          );
        },
      ),
      title: 'Lista de serviços feitos dentro do período',
    );
  }

  Widget listBuilder(ServicoPorStatusService service) {
    return FutureBuilder<List<Servico>>(
        future: listServices,
        builder: (context, AsyncSnapshot<List<Servico>> snapshot) {
          if (snapshot.hasData) {
            final items = snapshot.data;
            if (items.isNotEmpty) {
              populateSelected(items);
              return RefreshIndicator(
                  onRefresh: () async {
                    setState(() {
                      selected = [];
                    });
                    service.refresh();
                  },
                  child: buildServicoButtonList(snapshot, service));
            } else {
              return EmptyState(
                message: 'Parece que você ainda não cadastrou nenhum serviço. Você pode criar uma fatura sem serviços.',
                onRefresh: () async {
                  service.refresh();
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

  void populateSelected(List<Servico> items) {
    selected = items.where((element) => element.selected).toList();
  }

  Widget buildServicoButtonList(AsyncSnapshot<List<Servico>> snapshot, ServicoPorStatusService service) {
    final items = snapshot.data;
    return Padding(
      padding: const EdgeInsets.only(top: 2.0),
      child: ListView.separated(
        separatorBuilder: (_, __) => const Divider(),
        itemCount: items.length,
        itemBuilder: (BuildContext context, int index) {
          final servico = items[index];
          return ServicoCheckboxButton(
              checked: servico.selected ?? false,
              servico: servico,
              onPressed: (checked, value) {
                if (DateTime.now().isAfter(DateTime.parse(servico.data))) {
                  setState(() {
                    servico.selected = checked;
                    populateSelected(items);
                  });
                  if (widget.onSelected != null) {
                    widget.onSelected(value);
                  }
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                      ToastAlerts().alertMessage(message: 'Não é possível selecionar serviços ainda não prestados.'));
                }
              });
        },
      ),
    );
  }

  Widget _buildFloatingActionButton(BuildContext context) {
    return widget.floatingActionButton;
  }

  Widget _buildFixedActionButton() {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height * 0.12,
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: MediaQuery.of(context).size.width * 0.05,
          horizontal: MediaQuery.of(context).size.width * 0.05,
        ),
        child: RoundedButton(
          label: 'Continuar',
          onPressed: () {
            widget.onSubmit(selected);
          },
        ),
      ),
    );
  }
}
