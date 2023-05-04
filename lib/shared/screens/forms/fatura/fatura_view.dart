import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import '../../../../features/invoice/billing_date/invoice_date_view_controller.dart';
import '../../../../features/invoice/models/args_invoice_date.dart';
import '../../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/styles/application_colors.dart';
import '../../../../support/styles/decorations/box_decorations.dart';
import '../../../../support/utils/constants.dart';
import '../../../components/dots_separator.dart';
import '../../../components/toast.dart';
import '../../../icons/caveo_icons_icons.dart';
import '../../../models/fatura_model.dart';
import '../../../models/forma_recebimento.dart';
import '../../../models/meio_pagamento.dart';
import '../../../services/fatura_service.dart';
import '../../../utils/currency_format.dart';
import '../../../utils/date_format_utils.dart';
import '../../../utils/launch_url.dart';
import 'fatura_valor_form.dart';

class FaturaView extends StatefulWidget {
  final bool duplicateMode;
  final Fatura fatura;

  const FaturaView({super.key, required this.fatura, this.duplicateMode = false});
  @override
  _FaturaViewState createState() => _FaturaViewState();
}

class _FaturaViewState extends State<FaturaView> {
  final contatoExpansionController = ExpandableController();
  final servicosExpansionController = ExpandableController();

  @override
  void initState() {
    super.initState();
    contatoExpansionController.expanded = false;
    servicosExpansionController.expanded = false;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecorationApp.baseGradientBackground,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                height: 25,
              ),
              Container(
                decoration: BoxDecorationApp.containerTopRounded,
                child: Column(
                  children: [
                    _buildHeaderStatus(context),
                    _buildInformations(context),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          ),
          _buildHeaderStatusIcon(context),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      children: [_buildHeaderActions(context)],
    );
  }

  Widget _buildHeaderActions(BuildContext context) {
    if (!widget.fatura.isFaturado) return Container();

    final actions = <Widget>[];
    doDownload(String url) async {
      await LaunchUrl.launchInBrowser(url);
    }

    if (widget.fatura.status == 'FATURADO') {
      if (widget.fatura.pdfFile != null) {
        actions.add(_buildHeaderActionItem(
          context,
          label: 'PDF',
          imagePath: Constants.icPdfPath,
          onPressed: () => doDownload(widget.fatura.pdfFile!),
        ));
      }

      if (widget.fatura.xmlFile != null) {
        actions.add(_buildHeaderActionItem(
          context,
          label: 'XML',
          imagePath: Constants.icXmlPath,
          onPressed: () => doDownload(widget.fatura.xmlFile!),
        ));
      }

      //actions.add(const VerticalDivider());

      if (widget.fatura.xmlFile != null) {
        actions.add(
          _buildHeaderActionItem(
            context,
            label: 'Reenviar',
            imagePath: 'assets/resend.png',
            onPressed: () {
              // TODO : Colocar l10n
              if (widget.fatura.client!.financialEmail == '') {
                showDefaultBottomSheet(
                  title: 'Atenção',
                  message: 'Esta fatura não possui contato financeiro vinculado.',
                  onTapCancelButton: () {
                    Navigator.pop(context);
                  },
                );
              } else {
                showDefaultBottomSheet(
                  title: 'Atenção',
                  message: 'Os anexos dessa fatura seram reenviados para o contato financeiro.',
                  onTapCancelButton: () {
                    Navigator.pop(context);
                  },
                  onTapConfirmButton: () {
                    final service = Provider.of<FaturaService>(context, listen: false);
                    service.resendData(widget.fatura).then(
                      (value) {
                        Navigator.pop(context);
                        if (value.statusCode == 200) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            ToastAlerts.successMessage(message: 'Anexos reenviados!'),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            ToastAlerts.failureMessage(message: 'Falha ao reenviar anexos'),
                          );
                        }
                      },
                    );
                  },
                );
              }
            },
          ),
        );
      }
    }

    return IntrinsicHeight(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: actions,
      ),
    );
  }

  Widget _buildHeaderActionItem(BuildContext context, {String? label, String? imagePath, Function()? onPressed}) {
    return GestureDetector(
      onTap: onPressed!,
      child: Column(
        children: [
          Container(
            width: 48.0,
            height: 48.0,
            decoration: BoxDecoration(
              color: const Color(0xFFE9EEF6),
              borderRadius: BorderRadius.circular(50.0),
            ),
            child: Image(
              fit: BoxFit.scaleDown,
              image: AssetImage(imagePath!),
            ),
          ),
          const SizedBox(height: 8),
          Text(label ?? '', style: AppFonts.golosTextMedium(14, AppColors.darkGrey02)),
        ],
      ),
    );
  }

  String _getFaturaSubtitleTextHelper(Fatura fatura) {
    if (fatura.isCancelado) return 'Cancelamento realizado pelo usuário';
    if (fatura.isError) return fatura.mensagemError;
    return '';
  }

  Widget _iconHeaderWidget() {
    if (widget.duplicateMode) return SvgPicture.asset(Constants.icClonePath);

    return Icon(
      widget.fatura.style.icon,
      color: widget.fatura.style.color,
      size: 50,
    );
  }

  Widget _buildHeaderStatusIcon(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        const Icon(
          Icons.circle,
          size: 62,
          color: ApplicationColors.white,
        ),
        _iconHeaderWidget()
      ],
    );
  }

  Widget _buildHeaderStatus(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 30.0),
      child: Column(
        children: [
          Text(
            widget.duplicateMode ? 'Copiar faturamento' : widget.fatura.statusLabel,
            style: AppFonts.golosTextRegular(17, AppColors.grey),
          ),
          const SizedBox(height: 8),
          Text(_getFaturaSubtitleTextHelper(widget.fatura), style: AppFonts.golosTextMedium(14, AppColors.darkGrey02)),
        ],
      ),
    );
  }

  Future<void> _onTapValorLine() async {
    if (!widget.duplicateMode) return;

    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => FaturaValorForm(
          isEditMode: true,
          fatura: widget.fatura,
        ),
      ),
    );
    if (result != null) {
      setState(() {
        widget.fatura.total = result;
      });
    }
  }

  Widget _buildValorLine() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: InkWell(
        onTap: () => _onTapValorLine(),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const Icon(CaveoIcons.money, size: 20, color: ApplicationColors.grey),
                const SizedBox(width: 8),
                Text('Valor', style: AppFonts.golosTextRegular(16, AppColors.lightGrey01)),
              ],
            ),
            Row(
              children: [
                Text(
                  CurrencyFormat.money(widget.fatura.total) ?? '',
                  style: AppFonts.golosTextSemiBold(17, AppColors.baseBlue02),
                ),
                _arrowRightWidget(),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _arrowRightWidget() {
    if (widget.duplicateMode) Container();

    return const Padding(
      padding: EdgeInsets.only(left: 12),
      child: Icon(
        size: 15,
        FontAwesomeIcons.angleRight,
        color: ApplicationColors.grey,
      ),
    );
  }

  Widget _buildInformations(BuildContext context) {
    final lines = [_buildHeader(context), _buildDotedLine(context)];

    if (widget.fatura.client != null) {
      lines.add(
        Opacity(
          opacity: widget.duplicateMode ? 0.4 : 1,
          child: _buildLine(
            icon: CaveoIcons.clientes,
            title: 'Hospital',
            value: widget.fatura.client?.name,
          ),
        ),
      );
      lines.add(const Divider());
    }

    if (true) {
      lines.add(Opacity(
        opacity: widget.duplicateMode ? 0.4 : 1,
        child: _buildExpandableLine(
          context,
          icon: CaveoIcons.conta,
          title: 'Contato Financeiro',
          value: '',
          expanded: _buildContatoFinanceiro(context),
          controller: contatoExpansionController,
        ),
      ));
      lines.add(const Divider());
    }

    if (widget.fatura.servicos != null && widget.fatura.servicosLength > 0 && !widget.duplicateMode) {
      lines.add(_buildExpandableLine(
        context,
        icon: CaveoIcons.plantao,
        title: 'Serviços selecionados',
        value: widget.fatura.servicosLength.toString(),
        expanded: _buildServicosList(context),
        controller: servicosExpansionController,
      ));
      lines.add(const Divider());
    }

    if (widget.fatura.total != null) {
      lines.add(_buildValorLine());
      lines.add(
        const Divider(),
      );
    }

    if (widget.fatura.issueDate != null) {
      lines.add(
        Opacity(
          opacity: widget.duplicateMode ? 0.4 : 1,
          child: _buildLine(
            icon: CaveoIcons.calendar,
            title: 'Data de emissão',
            value: widget.duplicateMode
                ? DateFormatUtils.yMd(DateTime.now().toIso8601String())
                : DateFormatUtils.yMd(widget.fatura.issueDate ?? '-'),
          ),
        ),
      );
      lines.add(const Divider());
    }

    if (widget.fatura.expectedDate != null) {
      lines.add(_buildLine(
        icon: CaveoIcons.calendar,
        onTap: widget.duplicateMode
            ? () async {
                //
                final result = await Navigator.pushNamed(
                  context,
                  InvoiceDateViewController.route,
                  arguments: ArgumentsInvoiceDate(invoice: widget.fatura, isEditable: true),
                );
                if (result != null) {
                  setState(() {
                    widget.fatura.expectedDate = result as String;
                  });
                }
              }
            : null,
        title: 'Data de faturamento',
        value: DateFormatUtils.yMd(widget.fatura.expectedDate ?? '')!,
      ));
      lines.add(const Divider());
    }

    if (widget.fatura.formaRecebimento != null) {
      lines.add(
        _buildLine(
          icon: CaveoIcons.cartao,
          title: 'Recebimento',
          valueWidget: _buildRecebimento(
            context,
            formaRecebimento: widget.fatura.formaRecebimento!,
            meioPagamento: widget.fatura.meioPagamento!,
          ),
        ),
      );
      lines.add(const Divider());
    }

    if (widget.fatura.observation != null) {
      lines.add(_buildObservacoes(context, widget.fatura.observation!));
    }

    return Column(children: lines);
  }

  Widget _buildDotedLine(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 5),
      child: DotsSeparator(height: 1),
    );
  }

  Widget _buildExpandableLine(
    BuildContext context, {
    IconData? icon,
    String? title,
    String? value,
    Widget? expanded,
    ExpandableController? controller,
  }) {
    return Column(
      children: [
        GestureDetector(
          onTap: () {
            setState(() {
              controller.toggle();
            });
          },
          child: _buildLine(
            icon: icon!,
            title: title ?? '',
            value: value ?? '',
            trailing: IconButton(
              icon: _iconHelper(controller!.expanded),
              onPressed: () {
                setState(() {
                  controller.toggle();
                });
              },
            ),
          ),
        ),
        ExpandableNotifier(controller: controller, child: Expandable(expanded: expanded!, collapsed: Container()))
      ],
    );
  }

  Icon _iconHelper(bool state) {
    if (state) {
      return const Icon(Icons.expand_less, color: ApplicationColors.iconGreyColor);
    }
    return const Icon(Icons.expand_more, color: ApplicationColors.iconGreyColor);
  }

  Widget _buildLine({
    Function()? onTap,
    IconData? icon,
    String? title,
    String? value,
    Widget? valueWidget,
    Widget? trailing,
    bool breakLine = false,
  }) {
    final textStyleValue = AppFonts.golosTextRegular(15, AppColors.darkGrey);
    final textStyleTitle = AppFonts.golosTextRegular(16, AppColors.lightGrey01);

    final children = <Widget>[];

    children.add(Icon(
      icon ?? Icons.home,
      color: ApplicationColors.iconGreyColor,
    ));
    children.add(const SizedBox(
      width: 8,
    ));

    final titleWidget = Text(
      title ?? 'title_x',
      style: textStyleTitle,
    );
    final valueWidget = InkWell(
      onTap: onTap,
      child: Text(
        value ?? '',
        style: textStyleValue,
        textAlign: TextAlign.end,
      ),
    );

    if (breakLine) {
      children.add(
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [titleWidget, valueWidget],
        ),
      );
    } else {
      children.add(Expanded(child: titleWidget));
      children.add(
        const SizedBox(width: 26.0),
      );
      children.add(
        Expanded(child: valueWidget),
      );
    }

    if (onTap != null) {
      children.add(_arrowRightWidget());
    }

    if (trailing != null) {
      children.add(trailing);
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Row(children: children),
    );
  }

  Widget _buildContatoFinanceiro(BuildContext context) {
    final cliente = widget.fatura.client;
    final infos = <Widget>[];

    if (cliente?.phone != null) {
      infos.add(_buildContatoFinanceiroLine(context, icon: Icons.phone, value: cliente!.financialPhone!));
    }

    if (cliente?.financialEmail != null) {
      infos.add(_buildContatoFinanceiroLine(context, icon: Icons.email_outlined, value: cliente!.financialEmail!));
    }

    if (infos.isEmpty) return Container();

    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(children: infos),
    );
  }

  Widget _buildContatoFinanceiroLine(BuildContext context, {IconData? icon, String? value}) {
    final textStyleTitle = AppFonts.golosTextMedium(14, AppColors.darkGrey02);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Icon(icon, color: ApplicationColors.iconGreyColor),
        Text(
          value ?? 'value_x',
          style: textStyleTitle,
        )
      ],
    );
  }

  Widget _buildServicosList(BuildContext context) {
    final servicos = widget.fatura.servicos;

    if (servicos == null || servicos.isEmpty) return Container();

    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
          children: servicos.map((servico) {
        return _buildServicosListItem(context, description: servico.descricao!, date: servico.dataFormatada);
      }).toList()),
    );
  }

  Widget _buildServicosListItem(BuildContext context, {String? description, String? date}) {
    final textStyleTitle = AppFonts.golosTextRegular(16, AppColors.lightGrey01);
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(
        description ?? 'SEM DESCRIÇÃO',
        style: textStyleTitle,
      ),
      Text(date ?? 'date_x', style: textStyleTitle)
    ]);
  }

  Widget _buildObservacoes(BuildContext context, String text) {
    final textStyleTitle = AppFonts.golosTextRegular(16, AppColors.lightGrey01);

    return Opacity(
      opacity: widget.duplicateMode ? 0.4 : 1,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        child: Column(
          children: [
            Row(
              children: [
                const Icon(
                  Icons.description_outlined,
                  color: ApplicationColors.iconGreyColor,
                ),
                const SizedBox(width: 8),
                Text(
                  'Descrição',
                  style: textStyleTitle,
                )
              ],
            ),
            const SizedBox(
              height: 8,
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: const Color(0xFFE9EEF6), borderRadius: BorderRadius.circular(8.0)),
              child: Text(text),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildRecebimento(BuildContext context, {FormaRecebimento? formaRecebimento, MeioPagamento? meioPagamento}) {
    final textStyleTitle = Theme.of(context).textTheme.bodyLarge;
    final lines = <Widget>[];

    if (meioPagamento == null && formaRecebimento == null) return Container();

    if (meioPagamento != null) {
      lines.add(Text(
        meioPagamento.nome ?? '',
        style: textStyleTitle,
      ));

      if (meioPagamento.dadosBancarios != '') {
        lines.add(Text(
          meioPagamento.dadosBancarios,
          style: textStyleTitle,
        ));
      }
    } else {
      lines.add(Text(
        formaRecebimento!.nome ?? '',
        style: textStyleTitle,
      ));
    }

    return Column(crossAxisAlignment: CrossAxisAlignment.end, children: lines);
  }
}
