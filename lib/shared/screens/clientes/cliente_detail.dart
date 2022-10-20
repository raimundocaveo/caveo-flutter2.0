import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../features/client_flow/client_flow_factory.dart';
import '../../../support/components/dialog_confirmation_message.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/event_trigger.dart';
import '../../components/detail_row.dart';
import '../../models/cliente_model.dart';
import '../../repositories/query_parameters.dart';
import '../../services/cliente_service.dart';
import '../../utils/cnpj.dart';
import '../../utils/cpf.dart';
import '../../utils/gradients.dart';

class ClienteDetail extends StatefulWidget {
  final Cliente cliente;

  const ClienteDetail({super.key, required this.cliente});

  @override
  ClienteDetailState createState() => ClienteDetailState();
}

class ClienteDetailState extends State<ClienteDetail> with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    final service = Provider.of<ClienteService>(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        flexibleSpace: Container(
          decoration: CaveoGradients.baseGradient(context),
        ),
        title: Text(widget.cliente.name!, style: ApplicationTypography.appbarText),
        actions: <Widget>[
          IconButton(
            onPressed: () => _showModelMessageDialog(service),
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
              body: widget.cliente.name!,
              icon: Icons.person,
            ),
            DetailRow(
              title: 'Endereço',
              body: widget.cliente.address(),
              icon: Icons.location_pin,
            ),
            DetailRow(
              title: 'Email',
              body: widget.cliente.financialEmail!,
              icon: Icons.email,
            ),
            DetailRow(
              title: 'Documento',
              body: _formatDocumentNumbers,
              icon: Icons.receipt,
            )
          ],
        ),
      ),
    );
  }

  String get _formatDocumentNumbers {
    final document = widget.cliente.documentNumber;
    final isJuridicalPerson = widget.cliente.personKind == 'JURIDICA';

    if (isJuridicalPerson) return CNPJ.format(document!)!;

    return CPF.format(document!)!;
  }

  void _showModelMessageDialog(ClienteService service) {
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
  }

  Future<void> _deleteCliente(ClienteService service) async {
    await service.delete(widget.cliente.id!);

    final filterParams = <String, dynamic>{};
    final params = QueryParameters(params: filterParams);
    service.refresh(params: params);
    await EventTrigger.triggerEvent(event: Event.excluiu_cliente);
    await Future.delayed(const Duration(seconds: 1));

    await Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => ClientFlowFactory.selectClient(
          pageTitle: 'Clientes',
        ),
      ),
      (r) => r.isFirst,
    );

    // await Navigator.pushNamedAndRemoveUntil(
    //   context,
    //   ClientListViewController.route,
    //   (r) => r.isFirst,
    // );
  }
}
