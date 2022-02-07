import 'package:caveo/shared/components/empty_state.dart';
import 'package:caveo/shared/components/form_view.dart';
import 'package:caveo/shared/components/rounded_button.dart';
import 'package:caveo/shared/components/servico_checkbox_button.dart';
import 'package:caveo/shared/models/servico_model.dart';
import 'package:caveo/shared/repositories/query_parameters.dart';
import 'package:caveo/shared/services/servico_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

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

  @override
  Widget build(BuildContext context) {
    final childWidget = widget.child ?? Container();
    return FormView(
      pageTitle: widget.pageTitle,
      floatingActionButton: _buildFloatingActionButton(context),
      floatingActionButtonLocation: widget.floatingActionButtonLocation,
      content: Consumer<ServicoService>(
        builder: (_, service, child) {
          return Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                childWidget,
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Row(
                    children: [
                      Flexible(
                          child: TextFormField(
                        decoration: InputDecoration(
                          hintText: "Busque por nome",
                          prefixIcon: IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.search),
                          ),
                        ),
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
      title: "Lista de serviços feitos dentro do período",
    );
  }

  Widget listBuilder(ServicoService service) {
    QueryParameters queryParams = widget.queryParams ?? QueryParameters();

    return FutureBuilder<List<Servico>>(
        future: service.searchServiceByClientName(
            queryParams.params.values.first.toString()),
        builder: (context, AsyncSnapshot<List<Servico>> snapshot) {
          if (snapshot.hasData) {
            List<Servico> items = snapshot.data;
            if (items.length > 0) {
              populateSelected(items);
              return RefreshIndicator(
                  onRefresh: () async {
                    setState(() {
                      selected = [];
                    });
                    await service.refresh(params: queryParams);
                  },
                  child: buildServicoButtonList(snapshot, service));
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

  void populateSelected(List<Servico> items) {
    selected = items.where((element) => element.selected).toList();
  }

  Widget buildServicoButtonList(
      AsyncSnapshot<List<Servico>> snapshot, ServicoService service) {
    final items = snapshot.data;

    return Padding(
      padding: const EdgeInsets.only(top: 12.0),
      child: ListView.separated(
        separatorBuilder: (_, __) => Divider(),
        itemCount: items.length,
        itemBuilder: (BuildContext context, int index) {
          final servico = items[index];
          return ServicoCheckboxButton(
            checked: servico.selected ?? false,
            servico: servico,
            onPressed: (checked, value) {
              setState(() {
                servico.selected = checked;
                populateSelected(items);
              });

              if (widget.onSelected != null) {
                widget.onSelected(value);
              }
            },
          );
        },
      ),
    );
  }

  Widget _buildFloatingActionButton(BuildContext context) {
    final disabled = selected == null || selected.length == 0;
    return widget.floatingActionButton ??
        Container(
            padding: EdgeInsets.only(left: 32),
            child: RoundedButton(
                disabled: disabled,
                label: "Continuar",
                onPressed: () {
                  if (widget.onSubmit != null && !disabled) {
                    widget.onSubmit(selected);
                  }
                }));
  }
}
