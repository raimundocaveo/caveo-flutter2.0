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
  final String tipoPessoa;
  final Widget floatingActionButton;
  final FloatingActionButtonLocation floatingActionButtonLocation;
  final Function(Servico) onSelected;
  final Function(List<Servico>) onSubmit;

  const ServicoFormSelect(
      {Key key,
      this.pageTitle,
      this.tipoPessoa,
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
    QueryParameters params =
        QueryParameters(params: {"tipo_pessoa": widget.tipoPessoa});
    return FutureBuilder<List<Servico>>(
        future: service.list(params: params),
        builder: (context, AsyncSnapshot<List<Servico>> snapshot) {
          if (snapshot.hasData) {
            List<Servico> items = service.state;
            selected = List.from(items);

            if (items.length > 0) {
              return RefreshIndicator(
                  onRefresh: () async {
                    await service.refresh(params: params);
                  },
                  child: buildServicoButtonList(snapshot, service));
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

  Widget buildServicoButtonList(
      AsyncSnapshot<List<Servico>> snapshot, ServicoService service) {
    return Padding(
      padding: const EdgeInsets.only(top: 12.0),
      child: ListView.separated(
        separatorBuilder: (_, __) => Divider(),
        itemCount: snapshot.data.length,
        itemBuilder: (BuildContext context, int index) {
          final servico = service.state[index];
          return ServicoCheckboxButton(
            checked: selected.contains(servico) ?? false,
            servico: servico,
            onPressed: (checked, value) {
              final _entity = selected.firstWhere((el) => el.id == value.id);

              setState(() {
                if (!checked && _entity != null) selected.remove(_entity);
                else if (_entity != null) selected.add(value);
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
                label: "Continuar ${selected.length}",
                onPressed: () {
                  if (widget.onSubmit != null && !disabled) {
                    widget.onSubmit(selected);
                  }
                }));
  }
}
