import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/event_trigger.dart';
import '../../components/card_button.dart';
import '../../components/empty_state.dart';
import '../../components/rounded_button.dart';
import '../../icons/caveo_icons_icons.dart';
import '../../models/fatura_model.dart';
import '../../services/fatura_service.dart';
import '../../utils/check_function.dart';
import '../../utils/gradients.dart';
import '../forms/fatura/fatura_review.dart';
import '../forms/fatura/faturar_form.dart';
import 'fatura_list.dart';

class FaturaMain extends StatefulWidget {
  const FaturaMain({super.key});

  @override
  FaturaMainState createState() => FaturaMainState();
}

class FaturaMainState extends State<FaturaMain> {
  late Future<List<FaturasPorMes>> fetchPorMes;
  late Future<List<Fatura>> fetchRecentes;

  @override
  void initState() {
    final service = Provider.of<FaturaService>(context, listen: false);
    CheckFunctions.logoutUserIfNotAuthenticated(context);
    CheckFunctions.bankInitialRegister(context);
    fetchPorMes = service.fetchPorMes();
    fetchRecentes = service.fetchRecentes();
    EventTrigger.triggerEvent(event: Event.visualizou_notas_fiscais);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        flexibleSpace: Container(
          decoration: CaveoGradients.baseGradient(context),
        ),
        title: const Text(
          'Notas Fiscais',
          style: ApplicationTypography.appbarText,
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          listRecentsBuilder(),
          Expanded(
            child: FutureBuilder<List<FaturasPorMes>>(
              future: fetchPorMes,
              builder: (context, AsyncSnapshot<List<FaturasPorMes>> snapshot) {
                if (snapshot.hasData) {
                  final items = snapshot.data;
                  if (items!.isNotEmpty) {
                    return RefreshIndicator(
                      onRefresh: () async {},
                      child: _buildServicoButtonList(items),
                    );
                  } else {
                    return EmptyState(
                      message:
                          'Parece que você ainda não cadastrou nenhuma fatura. Cadastre alguma  fatura para começar.',
                      onRefresh: () async {},
                    );
                  }
                } else if (snapshot.hasError) {
                  return const Center(
                    child: Text(
                      'Tente novamente mais tarde.',
                      style: ApplicationTypography.label6sp,
                    ),
                  );
                } else {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const <Widget>[CircularProgressIndicator()],
                  );
                }
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildFixedActionButton(),
    );
  }

  Widget listRecentsBuilder() {
    return FutureBuilder<List<Fatura>>(
      future: fetchRecentes,
      builder: (context, AsyncSnapshot<List<Fatura>> snapshot) {
        if (snapshot.hasData) {
          final items = snapshot.data;

          if (items!.isNotEmpty) {
            return _buildServicoRecentesList(items);
          } else {
            return Container();
          }
        } else if (snapshot.hasError) {
          return Container();
        }
        return Container();
      },
    );
  }

  Widget _buildListCard({required String title, required Widget child, bool expand = true}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16).copyWith(bottom: 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(bottom: 4),
            child: Text(title, style: ApplicationTypography.labelBody),
          ),
          expand ? Expanded(child: child) : child
        ],
      ),
    );
  }

  Widget _buildServicoRecentesList(List<Fatura> items) {
    CardButton buildItem(Fatura item) => CardButton(
          icon: Icon(
            CaveoIcons.historico,
            color: Theme.of(context).colorScheme.secondary,
          ),
          labelText: item.dataEmissaoFormatada,
          subtitleText: item.client!.name!,
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => FaturaReview(fatura: item, enableSubmit: false)),
            );
          },
        );
    return _buildListCard(
      title: 'Nota fiscal mais recente',
      expand: false,
      child: Column(
        children: items.take(1).map((e) => buildItem(e)).toList(),
      ),
    );
  }

  Widget _buildFixedActionButton() {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height * 0.12,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 5,
            blurRadius: 7,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: MediaQuery.of(context).size.width * 0.05,
          vertical: MediaQuery.of(context).size.width * 0.05,
        ),
        child: RoundedButton(
          label: 'Faturar',
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const FaturarForm()),
            );
          },
        ),
      ),
    );
  }

  Widget _buildServicoButtonList(List<FaturasPorMes> items) {
    return _buildListCard(
      title: 'Notas',
      child: ListView.builder(
        itemCount: items.length,
        itemBuilder: (BuildContext context, int index) {
          final item = items[index];
          if (item.valor != 0) {
            return CardButton(
              icon: Text(
                item.formattedMonthAbbr,
                style: ApplicationTypography.mesIcon,
              ),
              labelText: item.formattedMonth,
              trailing: Row(
                children: [
                  Text(
                    item.formattedValor,
                    style: Theme.of(context).textTheme.bodyText1!.copyWith(
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF0090FF),
                        ),
                  ),
                  const Icon(
                    Icons.chevron_right,
                    size: 24.0,
                    color: ApplicationColors.black66,
                  ),
                ],
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => FaturaList(
                      filterParams: {
                        'data_emissao_before': item.firstDayOfMonthFormatted,
                        'data_emissao_after': item.lastDayOfMonthFormatted,
                      },
                    ),
                  ),
                );
              },
            );
          }
          return Container();
        },
      ),
    );
  }
}
