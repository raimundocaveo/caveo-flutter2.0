import 'package:caveo/shared/components/form_view.dart';
import 'package:caveo/shared/components/tipo_button.dart';
import 'package:caveo/shared/icons/caveo_icons_icons.dart';
import 'package:caveo/shared/screens/forms/fatura/faturar_cliente_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class FaturarTipoPessoa extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FormView(
      pageTitle: "Faturar",
      content: Expanded(child: listBuilder(context)),
      title: "Para quem essa nota será emitida?",
    );
  }

  Widget listBuilder(BuildContext context) {
    final nextAction = (String tipoPessoa) {
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => FaturaClienteForm(tipoPessoa: tipoPessoa)));
    };

    List<Widget> buttons = [
      TipoButton(
        icon: CaveoIcons.conta,
        descricao: "Pessoa fisica",
        onPressed: () {
          nextAction("FISICA");
        },
      ),
      TipoButton(
        icon: CaveoIcons.clientes,
        descricao: "Pessoa juridica",
        onPressed: () async {
          nextAction("JURIDICA");
        },
      )
    ];

    return Padding(
      padding: const EdgeInsets.only(top: 12.0),
      child: ListView.builder(
        itemCount: buttons.length,
        itemBuilder: (BuildContext context, int index) {
          return buttons[index];
        },
      ),
    );
    ;
  }
}
