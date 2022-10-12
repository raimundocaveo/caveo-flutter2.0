import 'package:flutter/material.dart';

import '../../../components/form_view.dart';
import '../../../components/tipo_button.dart';
import '../../../icons/caveo_icons_icons.dart';
import 'faturar_cliente_form.dart';

class FaturarTipoPessoa extends StatelessWidget {
  const FaturarTipoPessoa({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: FormView(
        pageTitle: 'Faturar',
        content: Expanded(child: listBuilder(context)),
        title: 'Para quem essa nota será emitida?',
      ),
    );
  }

  Widget listBuilder(BuildContext context) {
    void nextAction(String tipoPessoa) {
      Navigator.push(context, MaterialPageRoute(builder: (context) => FaturaClienteForm(tipoPessoa: tipoPessoa)));
    }

    final buttons = <Widget>[
      TipoButton(
        icon: CaveoIcons.conta,
        descricao: 'Pessoa Física',
        onPressed: () {
          nextAction('FISICA');
        },
      ),
      TipoButton(
        icon: CaveoIcons.clientes,
        descricao: 'Pessoa Juridica',
        onPressed: () async {
          nextAction('JURIDICA');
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
  }
}
