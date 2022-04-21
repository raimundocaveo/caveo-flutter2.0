import 'package:flutter/material.dart';

import '../icons/caveo_icons_icons.dart';
import '../models/servico_model.dart';
import '../models/subtipo_model.dart';
import '../models/tipo_model.dart';
import '../screens/forms/empresa/empresa_form.dart';
import '../screens/forms/fatura/faturar_form.dart';
import '../screens/forms/servico/plantao/calendar_view.dart';
import '../screens/forms/servico/servico_tipo_form.dart';
import 'main_actions.dart';
import '../utils/check_function.dart';

class FloatingButtonCaveo extends StatelessWidget {
  const FloatingButtonCaveo({Key key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12.0),
      child: FloatingActionButton(
        shape: const CircleBorder(side: BorderSide(width: 4.0, color:  Color(0xffE9EEF6))),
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
                CheckFunctions.logoutUserIfNotAuthenticated(context);
                return MainActions(
                  itens: [
                    ActionMenu(
                        label: 'Registrar serviço',
                        icon: CaveoIcons.clientes,
                        callback: () async {
                          final checkHasEmpresaSet = await CheckFunctions.checkHasCompany(context);
                          if (checkHasEmpresaSet) {
                            await Navigator.pushReplacement(
                                context, MaterialPageRoute(builder: (context) => ServicoTipoForm()));
                          } else {
                            await Navigator.pushReplacement(
                                context, MaterialPageRoute(builder: (context) => EmpresaForm()));
                          }
                        }),
                    ActionMenu(
                        label: 'Registrar Plantão',
                        icon: CaveoIcons.servicos,
                        callback: () async {
                          final checkHasEmpresaSet = await CheckFunctions.checkHasCompany(context);
                          if (checkHasEmpresaSet) {
                            await Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => PlantaoRecorrenciaCalendar(
                                  servico: Servico(
                                    tipo: Tipo(descricao: 'Plantão', id: '3'),
                                  ),
                                ),
                              ),
                            );
                          } else {
                            await Navigator.pushReplacement(
                                context, MaterialPageRoute(builder: (context) => EmpresaForm()));
                          }
                        }),
                    ActionMenu(
                        label: 'Emitir nota fiscal',
                        icon: CaveoIcons.money,
                        callback: () async {
                          final checkHasEmpresaSet = await CheckFunctions.checkHasCompany(context);
                          if (checkHasEmpresaSet) {
                            await Navigator.pushReplacement(
                                context, MaterialPageRoute(builder: (context) => FaturarForm()));
                          } else {
                            await Navigator.pushReplacement(
                                context, MaterialPageRoute(builder: (context) => EmpresaForm()));
                          }
                        })
                  ],
                );
              });
        },
      ),
    );
  }
}
