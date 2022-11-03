import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../support/components/dialog_confirmation_message.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/event_trigger.dart';
import '../../components/detail_row.dart';
import '../../components/toast.dart';
import '../../models/cliente_model.dart';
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
    print(widget.cliente.toJson());
    final service = Provider.of<ClienteService>(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        flexibleSpace: Container(
          decoration: CaveoGradients.baseGradient(context),
        ),
        title: Text(widget.cliente.name!, style: ApplicationTypography.appbarText),
        actions: <Widget>[
          PopupMenuButton(
            elevation: 5,
            shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(8))),
            child: const SizedBox(
              width: 60,
              child: Icon(Icons.more_vert_sharp),
            ),
            itemBuilder: (context) {
              return [
                PopupMenuItem(
                  child: Text(
                    'Editar',
                    style: ApplicationTypography.poppinsRegularDarkGray(14),
                  ),
                ),
                PopupMenuItem(
                  child: Text(
                    'Excluir',
                    style: ApplicationTypography.poppinsRegularDarkGray(14).copyWith(color: Colors.red),
                  ),
                ),
              ];
            },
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
            Navigator.pop(context, true);
            await _deleteCliente(service);
          },
        );
      },
      backgroundColor: ApplicationColors.transparent,
    );
  }

  Future<void> _deleteCliente(ClienteService service) async {
    try {
      await service.delete(widget.cliente.id!);
      await EventTrigger.triggerEvent(event: Event.excluiu_cliente);

      ScaffoldMessenger.of(context).showSnackBar(
        ToastAlerts.successMessage(message: 'Cliente removido com sucesso'),
      );
      Navigator.pop(context, true);
    } on Exception catch (_) {
      ScaffoldMessenger.of(context).showSnackBar(
        ToastAlerts.failureMessage(message: 'Falha ao remover cliente'),
      );
    }
  }
}
