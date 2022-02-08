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
  MainView({Key key}) : super(key: key);

  @override
  MainViewState createState() => MainViewState();
}

class MainViewState extends State<MainView> with TickerProviderStateMixin {
  bool isActionSheetVisible;
  bool hasEmpresa = false;
  var authService;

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
      // authService
      print('XXX');
      print('XXX '+e.toString());
      // authService.logout();
      // Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Login()));
    }
  }

  Future<bool> checkHasEmpresaV2() async {
    // print('--- - checkHasEmpresa rodou');
    var mySelf = await authService.myself();
    return (mySelf?.empresa?.nome != null);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: Padding(
          padding: EdgeInsets.only(bottom: 0.0, top: 12.0),
          child: FloatingActionButton(
            child: Icon(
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
                            label: "Registrar serviço",
                            icon: CaveoIcons.clientes,
                            callback: () async {
                              var checkHasEmpresa = await checkHasEmpresaV2();

                              if (checkHasEmpresa) {
                                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => ServicoTipoForm()));
                              } else {
                                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => EmpresaForm()));
                              }
                            }),
                        ActionMenu(
                            label: "Emitir nota fiscal",
                            icon: CaveoIcons.money,
                            callback: () async {
                              var checkHasEmpresa = await checkHasEmpresaV2();

                              if (checkHasEmpresa) {
                                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => FaturarForm()));
                              } else {
                                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => EmpresaForm()));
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
            color: Color(0xffE9EEF6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                MaterialButton(
                  onPressed: () {
                    print('---INICIO---');

                    // Navigator.pu(context, MaterialPageRoute(builder: (context) => ResetPassword()));
                    // Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => ResetPassword()));
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Icon(CaveoIcons.home),
                        Container(
                            padding: EdgeInsets.only(top: 8.0),
                            width: 64.0,
                            child: Text(
                              "Início",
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
                    "Cadastrar",
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.caption,
                  ),
                ),
                MaterialButton(
                  onPressed: () {},
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Icon(CaveoIcons.charts),
                        Container(
                          padding: EdgeInsets.only(top: 8.0),
                          width: 64.0,
                          child: Text(
                            "Relatórios",
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.caption,
                          ),
                        )
                      ],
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
                  padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 48.0),
                  child: Column(
                    children: [
                      buildUserRow(context),
                      SizedBox(height: 32.0),
                      Expanded(child: buildGraphCard()),
                      SizedBox(height: 20.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildFunctionButton("Serviços", CaveoIcons.servicos, () async {
                            var checkHasEmpresa = await checkHasEmpresaV2();

                            if (checkHasEmpresa) {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => ServicosMain()));
                            } else {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => EmpresaForm()));
                            }
                          }),
                          SizedBox(width: 16.0),
                          _buildFunctionButton("Faturar", CaveoIcons.faturar, () async {
                            var checkHasEmpresa = await checkHasEmpresaV2();

                            if (checkHasEmpresa) {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => FaturaMain()));
                            } else {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => EmpresaForm()));
                            }
                          }),
                          SizedBox(width: 16.0),
                          _buildFunctionButton("Tributos", CaveoIcons.tributos, () async {
                            var checkHasEmpresa = await checkHasEmpresaV2();

                            if (checkHasEmpresa) {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => TributosList()));
                            } else {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => EmpresaForm()));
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

  Widget buildUserRow(BuildContext context) {
    return Hero(
      tag: "user_profile_widget",
      child: GestureDetector(
        child: UserProfileWidget(expanded: false),
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => ProfilePage()));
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
      onPressed: () {
        onPressed();
      },
      child: Ink(
        decoration: BoxDecoration(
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
              SizedBox(height: 24.0),
              Align(
                alignment: Alignment.bottomLeft,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
                  child: Text(text, style: Theme.of(context).textTheme.bodyText2.copyWith(color: Colors.white)),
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
        borderRadius: BorderRadius.all(Radius.circular(16.0)),
        gradient: LinearGradient(
          begin: Alignment.bottomLeft,
          end: Alignment.topRight,
          colors: [Theme.of(context).primaryColor, Theme.of(context).colorScheme.secondary],
        ),
      ),
    );
  }
}
