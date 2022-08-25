import 'package:flutter/material.dart';

import '../../support/styles/application_typography.dart';
import '../models/servicos/sugestao_servico_model.dart';
import '../services/servico_service.dart';

class SuggestionTagAreaWidget extends StatelessWidget {
  final String textInput;
  final ServicoService service;
  final Function textFieldFunction;
  final VoidCallback removeCheck;

  const SuggestionTagAreaWidget({Key key, this.service, this.textInput, this.removeCheck, this.textFieldFunction})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return _suggestionBuilder(context);
  }

  Widget _suggestionBuilder(BuildContext context) {
    return Column(
      children: [
        const Align(
          alignment: Alignment.bottomLeft,
          child: Padding(
            padding: EdgeInsets.all(15.0),
            child: Text(
              'Favoritos:',
              style: ApplicationTypography.labelTextinput,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5.0),
          child: FutureBuilder<List<SugestaoServico>>(
              future: service.fetchAllSuggestionServices(),
              builder: (context, AsyncSnapshot<List<SugestaoServico>> snapshot) {
                if (snapshot.hasData) {
                  final items = snapshot.data;
                  if (items.isNotEmpty) {
                    return RefreshIndicator(
                      onRefresh: () async {
                        await service.fetchAllSuggestionServices();
                      },
                      child: _buildSuggestionTagList(items),
                    );
                  } else {
                    return const Padding(
                      padding: EdgeInsets.all(15),
                      child: Text(
                        'Vazio',
                        style: ApplicationTypography.labelDestaque,
                      ),
                    );
                  }
                } else if (snapshot.hasError) {
                  return const Text('Tente novamente mais tarde.');
                } else {
                  return const Padding(
                    padding: EdgeInsets.all(15.0),
                    child: Text(
                      'Carregando Favoritos..',
                      style: ApplicationTypography.labelDestaque,
                    ),
                  );
                }
              }),
        ),
      ],
    );
  }

  Widget _buildSuggestionTagList(List<dynamic> items) {
    final tags = items.map((e) => _buildTag(name: e.name, id: e.id)).toList();
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 10,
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
          color: const Color(0xff414855),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
          child: Row(
            children: [
              InkWell(
                onTap: () => textFieldFunction(name),
                child: Text(
                  name,
                  style: ApplicationTypography.subtitleLight,
                ),
              ),
              IconButton(
                padding: const EdgeInsets.only(left: 10),
                constraints: const BoxConstraints(),
                onPressed: () {
                  service.deleteSuggestionTag(id).then((value) {
                    removeCheck();
                  });
                },
                icon: const Icon(
                  Icons.close_rounded,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
