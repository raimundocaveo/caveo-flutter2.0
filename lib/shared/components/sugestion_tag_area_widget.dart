import 'package:flutter/material.dart';

import '../models/servicos/sugestao_servico_model.dart';
import '../services/servico_service.dart';
import '../utils/app_text_styles.dart';

class SugestionTagAreaWidget extends StatelessWidget {
  String textInput;
  final ServicoService service;
  final Function textfieldFunction;
  final VoidCallback removeCheck;

  SugestionTagAreaWidget({Key key, this.service, this.textInput,  this.removeCheck, this.textfieldFunction})
      : super(key: key);


  @override
  Widget build(BuildContext context) {
    return _sugestionBuilder(context);
  }

  Widget _sugestionBuilder(BuildContext context) {
    return Column(
      children: [
        Align(
            alignment: Alignment.bottomLeft,
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Text(
                'Favoritos:',
                style: TextStyles.labelTextinput,
              ),
            )),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5.0),
          child: FutureBuilder<List<SugestaoServico>>(
              future: service.fetchAllSugestionServices(),
              builder: (context, AsyncSnapshot<List<SugestaoServico>> snapshot) {
                if (snapshot.hasData) {
                  final items = snapshot.data;
                  if (items.isNotEmpty) {
                    return RefreshIndicator(
                      onRefresh: () async {
                        await service.fetchAllSugestionServices();
                      },
                      child: _buildSugestionTagList(items, service),
                    );
                  } else {
                    return Padding(
                      padding: const EdgeInsets.all(15),
                      child: Text(
                        'Vazio',
                        style: TextStyles.labelDestaque,
                      ),
                    );
                  }
                } else if (snapshot.hasError) {
                  return Text('Tente novamente mais tarde.');
                } else {
                  return Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Text(
                      'Carregando Favoritos..',
                      style: TextStyles.labelDestaque,
                    ),
                  );
                }
              }),
        ),
      ],
    );
  }

  Widget _buildSugestionTagList(List<dynamic> items, dynamic service) {
    final tags = items.map((e) => _buildTag(name: e.name, id: e.id,)).toList();
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: tags,
    );
  }

  Widget _buildTag({String name, int id}) {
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
                  onTap:() => textfieldFunction(name),
                  child: Text(
                    name,
                    style: TextStyles.subtitleLight,
                  ),
                ),
                IconButton(
                    padding: EdgeInsets.only(left: 10),
                    constraints: BoxConstraints(),
                    onPressed: () {
                      service.removeSugestionTag(id).then((value) {
                        removeCheck();
                      });
                    },
                    icon: const Icon(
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


