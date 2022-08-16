import 'package:flutter/material.dart';

import '../../../../support/styles/application_typography.dart';
import '../../../components/form_view.dart';
import '../../../models/servico_model.dart';
import 'servico_review.dart';

class ServicoColorForm extends StatefulWidget {
  final bool editMode;
  final Servico servico;

  const ServicoColorForm({Key key, this.servico, this.editMode = false}) : super(key: key);

  @override
  ServicoColorFormState createState() => ServicoColorFormState();
}

class ServicoColorFormState extends State<ServicoColorForm> {
  List<Map<String, String>> colorbank = [
    {'Laranja': '0xfffea00f'},
    {'Vermelho': '0xffff453b'},
    {'Azul': '0xff0b84fe'},
    {'Verde': '0xff2fd058'},
    {'Marron': '0xff986633'},
    {'Rosa': '0xfffe365e'},
    {'Preto': '0xff000000'},
  ];

  @override
  Widget build(BuildContext context) {
    return FormView(
      pageTitle: 'Serviços',
      content: Expanded(child: _buildTipoButtonList()),
      title: 'Escolha uma cor',
    );
  }

  Widget _buildTipoButtonList() {
    return Padding(
      padding: const EdgeInsets.only(top: 12.0),
      child: ListView.builder(
        itemCount: colorbank.length,
        itemBuilder: (BuildContext context, int index) {
          return InkWell(
            onTap: () => _submit(colorbank[index].values.first),
            child: Padding(
              padding: const EdgeInsets.only(left: 20.0, right: 20, top: 10),
              child: Container(
                child: Card(
                  elevation: 0,
                  color: Color(int.parse(colorbank[index].values.first)),
                  child: SizedBox(
                    height: 50,
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            colorbank[index].keys.first,
                            style: ApplicationTypography.poppinsWhite15,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  void _submit(String color) {
    final tempServico = widget.servico;
    tempServico.cor = color;

    if (widget.editMode) {
      Navigator.pop(context, color);
    } else {
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => ServicoReview(
                    servico: tempServico,
                    enableSubmit: true,
                  )));
    }
  }
}
