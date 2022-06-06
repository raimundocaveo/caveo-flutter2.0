import 'package:caveo/shared/components/detail_row.dart';
import 'package:caveo/shared/models/cliente_model.dart';
import 'package:caveo/shared/repositories/query_parameters.dart';
import 'package:caveo/shared/services/cliente_service.dart';
import 'package:caveo/shared/utils/cnpj.dart';
import 'package:caveo/shared/utils/gradients.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../support/components/dialog_confirmation_message.dart';
import '../../../support/styles/colors/application_colors.dart';
import '../../utils/app_text_styles.dart';
import 'clientes_list.dart';

class ClienteDetail extends StatefulWidget {
  final Cliente cliente;

  ClienteDetail({Key key, @required this.cliente}) : super(key: key);

  @override
  ClienteDetailState createState() => ClienteDetailState();
}

class ClienteDetailState extends State<ClienteDetail> with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    ClienteService service = Provider.of<ClienteService>(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        flexibleSpace: Container(
          decoration: CaveoGradients.baseGradient(context),
        ),
        title: Text(widget.cliente.nome, style: TextStyles.appbarText),
        actions: <Widget>[
          IconButton(
            onPressed: () {
              showModalBottomSheet(
                context: context,
                builder: (_) {
                  return DialogConfirmMessage(
                    title: 'Deletar cliente',
                    textButtonCancel: 'Cancelar',
                    textButtonConfirm: 'Deletar',
                    subtitle: 'Deseja realmente deletar cliente ?',
                    onPressed: () async {
                      await _deleteCliente(service);
                    },
                  );
                },
                backgroundColor: ApplicationColors.transparent,
              );
            },
            icon: const Icon(Icons.delete, color: ApplicationColors.backgroundColor),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 16.0, left: 8.0, right: 8.0),
        child: Column(
          children: [
            DetailRow(
              title: 'Nome',
              body: widget.cliente.nome,
              icon: Icons.person,
            ),
            DetailRow(
              title: 'Endereço',
              body: widget.cliente.endereco(),
              icon: Icons.location_pin,
            ),
            DetailRow(
              title: 'Email',
              body: widget.cliente.email,
              icon: Icons.email,
            ),
            DetailRow(
              title: 'JURIDICA',
              body: CNPJ.format(widget.cliente.numeroDocumento),
              icon: Icons.receipt,
            )
          ],
        ),
      ),
    );
  }

  Future<void> _deleteCliente(ClienteService service) async {
    await service.delete(widget.cliente.id);

    Map<String, dynamic> filterParams = {};
    QueryParameters params = QueryParameters(params: filterParams);
    service.refresh(params: params);

    await Future.delayed(Duration(seconds: 1));

    await Navigator.pushAndRemoveUntil(
        context, MaterialPageRoute(builder: (context) => const ClientesList()), (r) => r.isFirst);
  }
}
