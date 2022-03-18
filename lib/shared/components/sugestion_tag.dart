import 'package:flutter/material.dart';

import '../models/servicos/sugestao_servico_model.dart';
import '../services/servico_service.dart';
import '../utils/app_text_styles.dart';

class SugestionTag extends StatelessWidget {
  final SugestaoServico favorito;
  ServicoService service;
  final VoidCallback textfieldCallback;
  final VoidCallback removeCheck;

  SugestionTag({Key key, @required this.favorito, this.service, this.textfieldCallback, this.removeCheck})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FittedBox(
        fit: BoxFit.cover,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Color(0xff003897),
          ),
          child: Padding(
            padding: const EdgeInsets.only(top: 5, bottom: 5, right: 10, left: 10),
            child: Row(
              children: [
                InkWell(
                  onTap: () => textfieldCallback(),
                  child: Text(
                    favorito.name,
                    style: TextStyles.subtitleLight,
                  ),
                ),
                IconButton(
                    padding: EdgeInsets.only(left: 10),
                    constraints: BoxConstraints(),
                    onPressed: () {
                      service.removeSugestionTag(favorito.id).then((value) {
                        removeCheck();
                      });
                    },
                    icon: Icon(
                      Icons.close_rounded,
                      color: Colors.white,
                      size: 20,
                    ))
              ],
            ),
          ),
        ));
  }
}
