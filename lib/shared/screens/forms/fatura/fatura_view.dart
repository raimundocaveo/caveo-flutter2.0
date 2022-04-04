import 'package:expandable/expandable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import '../../../components/dots_separator.dart';
import '../../../icons/caveo_icons_icons.dart';
import '../../../models/fatura_model.dart';
import '../../../models/forma_recebimento.dart';
import '../../../models/meio_pagamento.dart';
import '../../../models/nota_fiscal_modal.dart';
import '../../../models/servico_model.dart';
import '../../../utils/app_text_styles.dart';
import '../../../utils/gradients.dart';
import '../../../utils/launch_url.dart';

class FaturaView extends StatefulWidget {
  final Fatura fatura;

  const FaturaView({Key key, this.fatura}) : super(key: key);

  @override
  _FaturaViewState createState() => _FaturaViewState();
}

class _FaturaViewState extends State<FaturaView> {
  final Color grayColor = const Color(0xFF93979E);
  final Color blackColor = const Color(0xFF39404A);
  final contatoExpansionController = ExpandableController();
  final servicosExpansionController = ExpandableController();

  @override
  void initState() {
    super.initState();
    contatoExpansionController.expanded = false;
    servicosExpansionController.expanded = false;
  }

//TODO : Refatorar tudo - Componentizar
  @override
  Widget build(BuildContext context) {
    return Container(
      child: _buildBody(context),
    );
  }

  BoxDecoration _buildViewContainerDecoration(BuildContext context) {
    return BoxDecoration(
        color: Theme.of(context).backgroundColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(15.0),
          topRight: Radius.circular(15.0),
        ));
  }

  Widget _buildBody(BuildContext context) {
    return Container(
      decoration: CaveoGradients.baseGradient(context),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                height: 25,
              ),
              Expanded(
                  child: Container(
                decoration: _buildViewContainerDecoration(context),
                child: SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: Column(
                    children: [
                      _buildHeaderStatus(context),
                      _buildInformations(context),
                      Padding(
                        padding: EdgeInsets.all(16),
                        child: InkWell(
                          onTap: () => LaunchUrl.launchInBrowser('mailto:caveoapp@gmail.com?subject=Solicitar cancelamento'),
                          child: Row(
                            children: [
                              Icon(
                                Icons.info,
                                color: Color(0xFF0090FF),
                              ),
                              SizedBox(
                                width: 8,
                              ),
                              Text('Solicitar cancelamento', style: Theme.of(context).textTheme.caption)
                            ],
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 50,
                      ),
                    ],
                  ),
                ),
              ))
            ],
          ),
          _buildHeaderStatusIcon(context),
          //_buildHeaderStatus(context),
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

    List<Widget> actions = [];
    Function(String) doDownload = (String url) async {
      await LaunchUrl.launchInBrowser(url);
    };

    if (widget.fatura.status == 'FATURADO') {
      //NotaFiscal nota = widget.fatura.notaFiscal;
      NotaFiscal nota = NotaFiscal(urlDownloadXml: 'mock', urlDownloadPdf: 'mock');
      if (nota.urlDownloadPdf != null) {
        actions.add(_buildHeaderActionItem(context,
            label: 'PDF', imagePath: 'assets/pdf.png', onPressed: () => doDownload(nota.urlDownloadPdf)));
      }

      if (nota.urlDownloadXml != null) {
        actions.add(_buildHeaderActionItem(context,
            label: 'XML', imagePath: 'assets/xml.png', onPressed: () => doDownload(nota.urlDownloadXml)));
      }
    }

    return Padding(
      padding: const EdgeInsets.only(top: 16, left: 16, right: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: actions,
      ),
    );
  }

  Widget _buildHeaderActionItem(BuildContext context, {String label, String imagePath, Function onPressed}) {
    Widget iconWidget;

    iconWidget = Image(image: AssetImage(imagePath));

    return GestureDetector(
      onTap: onPressed,
      child: Column(
        children: [
          Container(
            width: 48.0,
            height: 48.0,
            decoration: BoxDecoration(color: const Color(0xFFE9EEF6), borderRadius: BorderRadius.circular(50.0)),
            child: iconWidget,
          ),
          const SizedBox(
            height: 8,
          ),
          Text(label ?? 'label', style: TextStyles.labelReviews),
        ],
      ),
    );
  }

  String _getFaturaSubtitleText(Fatura fatura) {
    if (fatura.isNotaAutorizada) {
      NotaFiscal nota = fatura.notaFiscal;
      return "Número: ${nota.nfseNumero ?? "----"}";
    }
    if (fatura.isCancelado) return 'Cancelamento realizado pelo usuário';
    if (fatura.isError) return fatura.mensagemError;

    return '';
  }

  Widget _buildHeaderStatusIcon(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            Icon(
              Icons.circle,
              color: Colors.white,
              size: 62,
            ),
            Icon(
              widget.fatura.style.icon,
              color: widget.fatura.style.color,
              size: 55,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildHeaderStatus(BuildContext context) {
    String subtitleText = _getFaturaSubtitleText(widget.fatura);

    return Padding(
      padding: const EdgeInsets.only(top: 30.0),
      child: Column(
        children: [
          Text(widget.fatura.statusLabel != null ? widget.fatura.statusLabel : 'widget.fatura.statusLabel',
              style: TextStyles.labelReviews.copyWith(fontSize: 17)),
          const SizedBox(
            height: 8,
          ),
          Text(subtitleText != null ? subtitleText : 'subtitleText', style: TextStyles.labelReviews),
        ],
      ),
    );
  }

  Widget _buildValorLine() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(CaveoIcons.money, size: 20, color: Color(0xFF93979E)),
              SizedBox(
                width: 8,
              ),
              Text(
                'Valor',
                style: TextStyles.label6sp,
              ),
            ],
          ),
          Text(
            'R\$ ${widget.fatura?.valorServicos}',
            style: TextStyles.labelDestaqueValor,
          ),
        ],
      ),
    );
  }

  Widget _buildInformations(BuildContext context) {
    final lines = [
      Padding(
        padding: const EdgeInsets.only(bottom: 20.0),
        child: _buildHeader(context),
      ),
      _buildDotedLine(context)
    ];

    if (widget.fatura?.cliente != null) {
      lines.add(_buildLine(context, icon: CaveoIcons.clientes, title: 'Hospital', value: widget.fatura?.cliente?.nome));
      lines.add(const Divider());
    }

    if (true) {
      lines.add(_buildExpandableLine(context,
          icon: CaveoIcons.conta,
          title: 'Contato Financeiro',
          value: widget.fatura?.cliente?.financeiroNome ?? 'Financeiro',
          expanded: _buildContatoFinanceiro(context),
          controller: contatoExpansionController));
      lines.add(const Divider());
    }

    if (widget.fatura?.servicos != null && widget.fatura.servicosLength > 0) {
      lines.add(_buildExpandableLine(context,
          icon: CaveoIcons.plantao,
          title: 'Serviços selecionados',
          value: widget.fatura?.servicosLength.toString(),
          expanded: _buildServicosList(context),
          controller: servicosExpansionController));
      lines.add(const Divider());
    }

    if (widget.fatura?.valorServicos != null) {
      lines.add(_buildValorLine());
      lines.add(const Divider());
    }

    if (widget.fatura?.dataEmissao != null) {
      lines.add(_buildLine(context,
          icon: CaveoIcons.calendar, title: 'Data de emissão', value: widget.fatura?.dataEmissaoFormatada));
      lines.add(const Divider());
    }

    if (widget.fatura?.formaRecebimento != null) {
      lines.add(_buildLine(context,
          icon: CaveoIcons.cartao,
          title: 'Recebimento',
          valueWidget: _buildRecebimento(context,
              formaRecebimento: widget.fatura?.formaRecebimento, meioPagamento: widget.fatura?.meioPagamento)));
      lines.add(const Divider());
    }

    if (widget.fatura?.observacoes != null) {
      lines.add(_buildObservacoes(context, widget.fatura?.observacoes));
    }

    return Column(children: lines);
  }

  Widget _buildDotedLine(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 5),
      child: DotsSeparator(
        height: 1,
      ),
    );
  }

  Widget _buildExpandableLine(
    BuildContext context, {
    IconData icon,
    String title,
    String value,
    TextStyle valueStyle,
    Widget expanded,
    ExpandableController controller,
  }) {
    return Column(
      children: [
        GestureDetector(
          onTap: () {
            setState(() {
              controller.toggle();
            });
          },
          child: _buildLine(context,
              icon: icon,
              title: title,
              value: value,
              valueStyle: valueStyle,
              trailing: IconButton(
                icon: controller.expanded
                    ? Icon(
                        Icons.expand_less,
                        color: grayColor,
                      )
                    : Icon(
                        Icons.expand_more,
                        color: grayColor,
                      ),
                onPressed: () {
                  setState(() {
                    controller.toggle();
                  });
                },
              )),
        ),
        ExpandableNotifier(controller: controller, child: Expandable(expanded: expanded, collapsed: Container()))
      ],
    );
  }

  Widget _buildLine(BuildContext context,
      {IconData icon,
      String title,
      String value,
      Widget valueWidget,
      TextStyle valueStyle,
      Widget trailing,
      bool breakLine = false}) {
    TextStyle textStyleValue = TextStyles.labelTerms;
    TextStyle textStyleTitle = TextStyles.label6sp;

    List<Widget> children = [];

    children.add(Icon(
      icon ?? Icons.home,
      color: grayColor,
    ));
    children.add(const SizedBox(
      width: 8,
    ));

    final _titleWidget = Text(
      title != null ? title : 'title_x',
      style: textStyleTitle,
    );
    final _valueWidget = valueWidget ?? Text(value, style: textStyleValue, textAlign: TextAlign.end);

    if (breakLine) {
      children.add(Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [_titleWidget, _valueWidget],
      ));
    } else {
      children.add(Expanded(child: _titleWidget));
      children.add(const SizedBox(
        width: 26.0,
      ));
      children.add(Expanded(
        flex: 1,
        child: _valueWidget,
      ));
    }

    if (trailing != null) {
      children.add(trailing);
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Row(
        children: children,
      ),
    );
  }

  Widget _buildContatoFinanceiro(BuildContext context) {
    final cliente = widget?.fatura?.cliente;
    List<Widget> infos = [];

    if (cliente?.telefone != null) {
      infos.add(_buildContatoFinanceiroLine(context, icon: Icons.phone, value: cliente.telefone));
    }

    if (cliente?.email != null) {
      infos.add(_buildContatoFinanceiroLine(context, icon: Icons.email_outlined, value: cliente.email));
    }

    if (infos.length == 0) return Container();

    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(children: infos),
    );
  }

  Widget _buildContatoFinanceiroLine(BuildContext context, {IconData icon, String value}) {
    TextStyle textStyleTitle = TextStyles.labelReviews.copyWith(color: blackColor);
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Icon(icon, color: grayColor),
      Text(
        value != null ? value : 'value_x',
        style: textStyleTitle,
      )
    ]);
  }

  Widget _buildServicosList(BuildContext context) {
    List<Servico> servicos = widget.fatura?.servicos;

    if (servicos == null || servicos.length == 0) return Container();

    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
          children: servicos.map((servico) {
        return _buildServicosListItem(context, description: servico.descricao, date: servico.dataFormatada);
      }).toList()),
    );
  }

  Widget _buildServicosListItem(BuildContext context, {String description, String date}) {
    TextStyle textStyleTitle = TextStyles.label6sp;
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(
        description != null ? description : 'SEM DESCRIÇÃO',
        style: textStyleTitle,
      ),
      Text(date != null ? date : 'date_x', style: textStyleTitle)
    ]);
  }

  Widget _buildObservacoes(BuildContext context, String text) {
    TextStyle textStyleValue = TextStyles.labelOptionDialog;
    TextStyle textStyleTitle =TextStyles.label6sp;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          Row(
            children: [
              Icon(
                Icons.description_outlined,
                color: grayColor,
              ),
              const SizedBox(
                width: 8,
              ),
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
            child: Text(text != null ? text : 'text_x'),
          )
        ],
      ),
    );
  }

  Widget _buildRecebimento(BuildContext context, {FormaRecebimento formaRecebimento, MeioPagamento meioPagamento}) {
    TextStyle textStyleTitle = Theme.of(context).textTheme.bodyText1.copyWith(color: blackColor);
    List<Widget> lines = [];

    // return Container();

    if (meioPagamento == null && formaRecebimento == null) return Container();

    if (meioPagamento != null) {
      lines.add(Text(
        meioPagamento != null ? meioPagamento.nome : 'meioPagamento_x',
        style: textStyleTitle,
      ));

      if (meioPagamento.dadosBancarios != '')
        lines.add(Text(
          meioPagamento != null ? meioPagamento.dadosBancarios : 'dados_x',
          style: textStyleTitle,
        ));
    } else if (formaRecebimento != null) {
      lines.add(Text(
        formaRecebimento != null ? formaRecebimento.nome : 'formaRecebimento_x',
        style: textStyleTitle,
      ));
    }

    return Column(crossAxisAlignment: CrossAxisAlignment.end, children: lines);
  }
}
