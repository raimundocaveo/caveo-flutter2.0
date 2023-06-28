import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../features/client_flow/client_flow_factory.dart';
import '../../../../features/services/di/service_factory.dart';
import '../../../../support/components/continue_button.dart';
import '../../../../support/components/dialog_confirmation_message.dart';
import '../../../../support/components/review_item.dart';
import '../../../../support/enums/nav_client_flow.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/styles/application_colors.dart';
import '../../../../support/utils/event_trigger.dart';
import '../../../components/form_view.dart';
import '../../../components/rounded_button.dart';
import '../../../components/toast.dart';
import '../../../models/servico_model.dart';
import '../../../services/auth_service.dart';
import '../../../services/servico_service.dart';
import '../../../utils/currency_format.dart';
import '../../../utils/date_format_utils.dart';
import '../../servicos/servicos_main.dart';
import 'servico_description_form.dart';
import 'servico_observacao_form.dart';
import 'servico_paciente_form.dart';
import 'servico_tipo_form.dart';
import 'servico_valor_form.dart';

class ServicoReview extends StatefulWidget {
  Servico servico;
  final bool enableEdit;
  final bool enableSubmit;

  ServicoReview({
    super.key,
    required this.servico,
    this.enableSubmit = false,
    this.enableEdit = false,
  });
  @override
  ServicoReviewState createState() => ServicoReviewState();
}

class ServicoReviewState extends State<ServicoReview> {
  bool editMode = false;
  bool submitProgress = false;

  @override
  void initState() {
    EventTrigger.triggerEvent(event: Event.visualizou_detalhe_servico);
    super.initState();
  }

  Widget get _buttonTypeHelper {
    if (editMode) {
      return ContinueButton(
        submitProgress: true,
        label: 'Salvar',
        onPressed: () async => await _updateService(),
      );
    } else if (widget.servico.status == 'PREVISTO') {
      return _checkStatusService;
    } else if (widget.enableSubmit) {
      return ContinueButton(
        submitProgress: true,
        onPressed: () async => await _submit(),
      );
    }
    return Container();
  }

  Widget get _checkStatusService {
    if (widget.servico.status == ServicoStatus.PREVISTO.name) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Row(
          children: [
            Expanded(
              child: RoundedButton(
                label: 'Não Realizado',
                flat: true,
                flatColor: const Color(0xFFDF5060),
                flatBorderColor: const Color(0xFFDF5060),
                flatTextColor: Colors.white,
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    backgroundColor: ApplicationColors.transparent,
                    builder: (_) => DialogConfirmMessage(
                      title: 'Alterar status do serviço',
                      image: 'assets/faturar.png',
                      textButtonCancel: 'Cancelar',
                      textButtonConfirm: 'Confirmar',
                      onPressed: () async {
                        await _updateStatusService(status: 'NAO_PRESTADO');
                      },
                    ),
                  );
                },
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: RoundedButton(
                label: 'Realizado',
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    backgroundColor: ApplicationColors.transparent,
                    builder: (_) => DialogConfirmMessage(
                      title: 'Alterar status do serviço',
                      image: 'assets/faturar.png',
                      textButtonCancel: 'Cancelar',
                      textButtonConfirm: 'Confirmar',
                      onPressed: () async {
                        await _updateStatusService(status: 'NAO_FATURADO');
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      );
    }
    return Container();
  }

  Widget _buildPriceReviewItem({required String title}) {
    if (widget.servico.valorServico != 0.0) {
      return ReviewItem(
        title: 'Valor',
        editMode: editMode,
        value: CurrencyFormat.money(widget.servico.valorServico),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ServicoValorForm(
                servico: widget.servico,
                editMode: true,
              ),
            ),
          );
          if (result != null) {
            setState(() {
              widget.servico.valorServico = result;
            });
          }
        },
      );
    }
    return Container();
  }

  @override
  Widget build(BuildContext context) {
    _loadServiceArgs(context);
    return FormView(
      title: 'Resumo',
      pageTitle: 'Serviços',
      isScrollable: true,
      floatingActionButton: _buttonTypeHelper,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      content: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ReviewItem(
              title: 'Data',
              value: DateFormatUtils.dMMMY(widget.servico.data!),
              editMode: editMode,
              onPressed: () async {
                final datetime = await showDatePicker(
                  locale: const Locale('pt'),
                  helpText: ('Confirme a data'),
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2020),
                  lastDate: DateTime(2030),
                );
                if (datetime != null) {
                  setState(() {
                    widget.servico.data = datetime.toIso8601String();
                  });
                }
              },
            ),
            ReviewItem(
              title: 'Hospital',
              editMode: editMode,
              value: widget.servico.cliente!.name,
              onPressed: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ClientFlowFactory.selectClient(
                      onSelected: (_) {},
                      pageTitle: 'Serviços',
                      navigation: NavClientFlow.clientEdit,
                    ),
                  ),
                );
                if (result != null) {
                  setState(() {
                    widget.servico.cliente = result;
                  });
                }
              },
            ),
            ReviewItem(
              title: 'Serviço',
              editMode: editMode,
              value: widget.servico.descricao,
              onPressed: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ServicoDescriptionForm(servico: widget.servico, editMode: true),
                  ),
                );
                if (result != null) {
                  setState(() {
                    widget.servico.descricao = result;
                  });
                }
              },
            ),
            ReviewItem(
              title: 'Tipo',
              editMode: editMode,
              value: widget.servico.tipo!.description,
              onPressed: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ServicoTipoForm(servico: widget.servico, editMode: true),
                  ),
                );
                if (result != null) {
                  setState(() {
                    widget.servico.tipo = result;
                  });
                }
              },
            ),
            ReviewItem(
              title: 'Paciente',
              editMode: editMode,
              value: widget.servico.paciente,
              onPressed: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ServicoPacienteForm(servico: widget.servico, editMode: true),
                  ),
                );
                if (result != null) {
                  setState(() {
                    widget.servico.paciente = result;
                  });
                }
              },
            ),
            ReviewItem(
              title: 'Observações',
              editMode: editMode,
              value: widget.servico.observacoes,
              onPressed: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ServicoObservacaoForm(servico: widget.servico, editMode: true),
                  ),
                );
                if (result != null) {
                  setState(() {
                    widget.servico.observacoes = result;
                  });
                }
              },
            ),
            _buildPriceReviewItem(title: 'Valor'),
            ReviewItem(
              title: 'Cor',
              editMode: editMode,
              value: widget.servico.cor,
              onPressed: () {
                Navigator.pushNamed(context, ServiceFactory.selectColor, arguments: widget.servico);
              },
              // onPressed: () async {
              //   final result = await Navigator.push(
              //     context,
              //     MaterialPageRoute(
              //       builder: (context) => ServicoColorForm(servico: widget.servico, editMode: true),
              //     ),
              //   );
              //   if (result != null) {
              //     setState(() {
              //       widget.servico.cor = result;
              //     });
              //   }
              // },
            ),
            ReviewItem(
              title: 'Status',
              value: widget.servico.status,
            ),
            _serviceCompletionStatusTagWidget,
            const SizedBox(height: 80),
          ],
        ),
      ),
      actions: _buttonTools,
    );
  }

  Widget get _serviceCompletionStatusTagWidget {
    final status = widget.servico.status;

    if (status == 'PREVISTO') return const SizedBox();

    return Container(
      decoration: BoxDecoration(
        color: _serviceCompletionStatusColor,
        borderRadius: const BorderRadius.all(Radius.circular(5)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(5.0),
        child: Text(
          _serviceCompletionStatusMessage,
          style: AppFonts.golosTextMedium(16, AppColors.white),
        ),
      ),
    );
  }

  Color? get _serviceCompletionStatusColor {
    final status = widget.servico.status;

    if (status == 'NAO_PRESTADO') return const Color(0xFFDF5060);
    if (status == 'NAO_FATURADO' || status == 'FATURADO') return const Color(0xff0090FF);
  }

  String get _serviceCompletionStatusMessage {
    final status = widget.servico.status;

    if (status == 'PREVISTO') return 'Pendente';
    if (status == 'NAO_PRESTADO') return 'Serviço não realizado';
    if (status == 'NAO_FATURADO' || status == 'FATURADO') return 'Serviço realizado';

    return '';
  }

  List<Widget> get _buttonTools {
    if (widget.enableEdit && widget.servico.status != 'FATURADO') {
      return [
        IconButton(
          onPressed: () {
            setState(() {
              editMode = !editMode;
            });
          },
          icon: editMode
              ? const Icon(
                  Icons.edit,
                  color: ApplicationColors.white,
                )
              : const Icon(
                  Icons.edit_outlined,
                  color: ApplicationColors.white,
                ),
        ),
        IconButton(
          onPressed: () {
            showModalBottomSheet(
              context: context,
              backgroundColor: ApplicationColors.transparent,
              builder: (_) => DialogConfirmMessage(
                title: 'Realmente deseja excluir?',
                image: 'assets/faturar.png',
                textButtonCancel: 'Cancelar',
                textButtonConfirm: 'Confirmar',
                onPressed: () async {
                  await _deleteService();
                },
              ),
            );
          },
          icon: const Icon(Icons.delete_outline),
        )
      ];
    }
    return [];
  }

  Future _updateService() async {
    final service = Provider.of<ServicoService>(context, listen: false);
    final eventParameters = {'tipo_servico': widget.servico.tipo!.description};

    try {
      await service.update(widget.servico);
      await EventTrigger.triggerEvent(event: Event.editou_servico, parameters: eventParameters);
      //  AlertUtils.notifySuccess(context: context, message: 'Serviço atualizado');
      await Navigator.pushAndRemoveUntil(
          context, MaterialPageRoute(builder: (context) => const ServicosMain()), (r) => r.isFirst);
    } on Exception catch (_) {
      // AlertUtils.notifyError(context: context, message: 'Erro ao atualizar serviço');
    }
  }

  Future _updateStatusService({String? status}) async {
    final service = Provider.of<ServicoService>(context, listen: false);
    widget.servico.status = status!;
    try {
      await service.update(widget.servico);
      //  AlertUtils.notifySuccess(context: context, message: 'Serviço Atualizado');
      await Navigator.pushAndRemoveUntil(
          context, MaterialPageRoute(builder: (context) => const ServicosMain()), (r) => r.isFirst);
    } on Exception catch (_) {
      //    AlertUtils.notifyError(context: context, message: 'Erro ao atualizar serviço');
    }
  }

  Future _deleteService() async {
    final service = Provider.of<ServicoService>(context, listen: false);
    final eventParameters = {'tipo_servico': widget.servico.tipo!.description};

    try {
      await service.delete(widget.servico.id!);
      await EventTrigger.triggerEvent(event: Event.excluiu_servico, parameters: eventParameters);
      //AlertUtils.notifySuccess(context: context, message: 'Serviço excluído');
      await Navigator.pushAndRemoveUntil(
          context, MaterialPageRoute(builder: (context) => const ServicosMain()), (r) => r.isFirst);
    } on Exception catch (_) {
      // AlertUtils.notifyError(message: 'Erro ao excluir serviço');
    }
  }

  void _checkFutureServicePlan() {
    if (DateTime.now().isBefore(DateTime.parse(widget.servico.data!))) {
      widget.servico.previsto = true;
    } else {
      widget.servico.previsto = false;
    }
  }

  Future _submit() async {
    if (!submitProgress) {
      setState(() {
        submitProgress = true;
      });
      final service = Provider.of<ServicoService>(context, listen: false);
      final authService = Provider.of<AuthService>(context, listen: false);
      final myself = await authService.myself();

      _checkFutureServicePlan();
      widget.servico.empresa = myself.enterprises!.first;

      final servico = widget.servico;
      try {
        final response = await service.create(servico);
        if (response.ok) {
          setState(() {
            submitProgress = false;
            EventTrigger.triggerEvent(
                event: Event.adicionou_servico, parameters: {'tipo_servico': servico.tipo!.description!});
          });

          ToastAlerts.successMessage(message: 'Serviço registrado com sucesso.');

          await Navigator.pushAndRemoveUntil(
              context, MaterialPageRoute(builder: (context) => const ServicosMain()), (r) => r.isFirst);
        }
      } on Exception catch (_) {
        setState(() {
          submitProgress = false;
        });
        ToastAlerts().alertMessage(message: 'Cadastro de serviço falhou.');
      }
    }
  }

  void _loadServiceArgs(BuildContext context) {
    if (widget.servico == null) {
      final x = ModalRoute.of(context)!.settings.arguments as String;
      final Map<String, dynamic> serviceMap = jsonDecode(x);
      widget.servico = Servico.fromJson(serviceMap);
    }
  }
}
