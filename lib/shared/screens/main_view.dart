import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../components/user_profile_widget.dart';
import '../icons/caveo_icons_icons.dart';
import '../services/auth_service.dart';
import 'faturamento/faturamento_dashboard_card.dart';
import 'faturas/fatura_main.dart';
import 'forms/empresa/empresa_form.dart';
import 'forms/fatura/faturar_form.dart';
import 'forms/servico/servico_tipo_form.dart';
import 'main_actions.dart';
import 'profile/profile_page.dart';
import 'servicos/servicos_main.dart';
import 'tributos/tributos_list.dart';

class MainView extends StatefulWidget {
  const MainView({Key key}) : super(key: key);

  @override
  MainViewState createState() => MainViewState();
}

class MainViewState extends State<MainView> with TickerProviderStateMixin {
  bool isActionSheetVisible;
  bool hasEmpresa = false;
  AuthService authService;

  @override
  void initState() {
    super.initState();
    isActionSheetVisible = false;
    authService = Provider.of<AuthService>(context, listen: false);
    prepareCacheCheckHasEmpresa();
  }

  void onActionClick() {
    print("Clicou em alguma acao");
  }

  void prepareCacheCheckHasEmpresa() async {
    print('--- - prepareCacheCheckHasEmpresa rodou');

    try {
      var mySelf = await authService.myself();
    } catch (e) {
      print('XXX ' + e.toString());
    }
  }

  Future<bool> checkHasEmpresaV2() async {
    final mySelf = await authService.myself();
    return (mySelf?.empresa?.nome != null);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: Padding(
          padding: const EdgeInsets.only(top: 12.0),
          child: FloatingActionButton(
            child: const Icon(
              CaveoIcons.logo,
              color: Color(0xff65E37C),
            ),
            elevation: 0,
            backgroundColor: Theme.of(context).primaryColor,
            onPressed: () {
              showModalBottomSheet(
                  context: context,
                  elevation: 32,
                  builder: (BuildContext bc) {
                    return MainActions(
                      itens: [
                        ActionMenu(
                            label: 'Registrar serviço',
                            icon: CaveoIcons.clientes,
                            callback: () async {
                              final checkHasEmpresa = await checkHasEmpresaV2();
                              if (checkHasEmpresa) {
                                await Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            ServicoTipoForm()));
                              } else {
                                await Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => EmpresaForm()));
                              }
                            }),
                        ActionMenu(
                            label: 'Emitir nota fiscal',
                            icon: CaveoIcons.money,
                            callback: () async {
                              final checkHasEmpresa = await checkHasEmpresaV2();
                              if (checkHasEmpresa) {
                                await Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => FaturarForm()));
                              } else {
                                await Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => EmpresaForm()));
                              }
                            })
                      ],
                    );
                  });
            },
          ),
        ),
        bottomNavigationBar: BottomAppBar(
          child: Container(
            height: 72.0,
            color: const Color(0xffE9EEF6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                MaterialButton(
                  onPressed: () {},
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        const Icon(CaveoIcons.home),
                        Container(
                            padding: const EdgeInsets.only(top: 8.0),
                            width: 64.0,
                            child: Text(
                              'Início',
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.caption,
                            ))
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: Text(
                    'Cadastrar',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.caption,
                  ),
                ),
                InkWell(
                  onTap: () => _showToast(context),
                  child: MaterialButton(
                    disabledTextColor: Colors.black12,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          const Icon(CaveoIcons.charts),
                          Container(
                            padding: const EdgeInsets.only(top: 8.0),
                            width: 64.0,
                            child: const Text(
                              'Relatórios',
                              textAlign: TextAlign.center,
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        body: Stack(
          children: [
            _buildGradientBackground(context),
            Column(children: [
              Expanded(
                child: Container(
                  height: 40.0,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 24.0, vertical: 48.0),
                  child: Column(
                    children: [
                      buildUserRow(context),
                      const SizedBox(height: 32.0),
                      Expanded(child: buildGraphCard()),
                      const SizedBox(height: 20.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildFunctionButton('Serviços', CaveoIcons.servicos,
                              () async {
                            final checkHasEmpresa = await checkHasEmpresaV2();

                            if (checkHasEmpresa) {
                              await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => ServicosMain()));
                            } else {
                              await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => EmpresaForm()));
                            }
                          }),
                          const SizedBox(width: 16.0),
                          _buildFunctionButton('Faturar', CaveoIcons.faturar,
                              () async {
                            final checkHasEmpresa = await checkHasEmpresaV2();

                            if (checkHasEmpresa) {
                              await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => FaturaMain()));
                            } else {
                              await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => EmpresaForm()));
                            }
                          }),
                          const SizedBox(width: 16.0),
                          _buildFunctionButton('Tributos', CaveoIcons.tributos,
                              () async {
                            final checkHasEmpresa = await checkHasEmpresaV2();

                            if (checkHasEmpresa) {
                              await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => TributosList()));
                            } else {
                              await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => EmpresaForm()));
                            }
                          }),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ]),
          ],
        ));
  }

  void _showToast(BuildContext context) {
    final scaffold = ScaffoldMessenger.of(context);
    scaffold.showSnackBar(
      const SnackBar(
        content: Text(
          'Esta funcionalidade está sendo desenvolvida.',
          style: TextStyle(color: Colors.white),
          textAlign: TextAlign.center,
        ),
        behavior: SnackBarBehavior.floating,
        backgroundColor: Color(0xef474a51),
        duration: Duration(seconds: 2),
      ),
    );
  }

  Widget buildUserRow(BuildContext context) {
    return Hero(
      tag: 'user_profile_widget',
      child: GestureDetector(
        child: UserProfileWidget(expanded: false),
        onTap: () {
          Navigator.push(
              context, MaterialPageRoute(builder: (context) => ProfilePage()));
        },
      ),
    );
  }

  Widget buildGraphCard() {
    return FaturamentoDashboardCard();
  }

  Widget _buildFunctionButton(String text, IconData icon, Function onPressed) {
    return Expanded(
        child: TextButton(
      style: TextButton.styleFrom(
        primary: Theme.of(context).primaryColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        padding: const EdgeInsets.all(0.0),
      ),
      onPressed: onPressed,
      child: Ink(
        decoration: const BoxDecoration(
          shape: BoxShape.rectangle,
          gradient: LinearGradient(
            begin: Alignment.bottomLeft,
            end: Alignment.topRight,
            stops: [0.5, 1.0],
            colors: [
              Color(0xff12C869),
              Color(0xff65E37C),
            ],
          ),
          borderRadius: BorderRadius.all(Radius.circular(8.0)),
        ),
        child: Container(
          alignment: Alignment.center,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Icon(
                    icon,
                    size: 48.0,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 24.0),
              Align(
                alignment: Alignment.bottomLeft,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      vertical: 8.0, horizontal: 12.0),
                  child: Text(text,
                      style: Theme.of(context)
                          .textTheme
                          .bodyText2
                          .copyWith(color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    ));
  }

  Container _buildGradientBackground(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.5,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(16.0)),
        gradient: LinearGradient(
          begin: Alignment.bottomLeft,
          end: Alignment.topRight,
          colors: [
            Theme.of(context).primaryColor,
            Theme.of(context).colorScheme.secondary
          ],
        ),
      ),
    );
  }
}
