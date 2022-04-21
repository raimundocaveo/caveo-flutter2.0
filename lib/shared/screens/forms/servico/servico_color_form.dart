import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../components/empty_state.dart';
import '../../../components/error_state.dart';
import '../../../components/form_view.dart';
import '../../../components/rounded_button.dart';
import '../../../components/suggestion_tag_area_widget.dart';
import '../../../icons/caveo_icons_icons.dart';
import '../../../models/servico_model.dart';
import '../../../models/tipo_model.dart';
import '../../../repositories/query_parameters.dart';
import '../../../services/servico_service.dart';
import '../../../services/tipo_service.dart';
import '../../../utils/app_text_styles.dart';
import '../../../utils/date_format_utils.dart';
import '../../../utils/string_utils.dart';
import '../../../utils/tipo_icon_map.dart';
import 'servico_observacao_form.dart';
import 'servico_paciente_form.dart';
import 'servico_review.dart';

class ServicoColorForm extends StatefulWidget {
  const ServicoColorForm({Key key, this.servico}) : super(key: key);
  final Servico servico;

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
                  color:  Color(int.parse(colorbank[index].values.first)),
                  child: Container(
                    height: 50,
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            colorbank[index].keys.first,
                            style: TextStyles.poppinsWhite15,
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

    Navigator.push(context, MaterialPageRoute(builder: (context) => ServicoReview(servico: tempServico)));
  }
}
