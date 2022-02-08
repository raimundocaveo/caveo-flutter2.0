import 'package:caveo/shared/components/dots_separator.dart';
import 'package:caveo/shared/icons/caveo_icons_icons.dart';
import 'package:caveo/shared/models/fatura_model.dart';
import 'package:caveo/shared/models/forma_recebimento.dart';
import 'package:caveo/shared/models/meio_pagamento.dart';
import 'package:caveo/shared/models/nota_fiscal_modal.dart';
import 'package:caveo/shared/models/servico_model.dart';
import 'package:caveo/shared/utils/input.dart';
import 'package:flutter/material.dart';
import 'package:expandable/expandable.dart';
import 'package:url_launcher/url_launcher.dart';

class FaturaView extends StatefulWidget {
  final Fatura fatura;

  const FaturaView({Key key, this.fatura}) : super(key: key);

  @override
  _FaturaViewState createState() => _FaturaViewState();
}

class _FaturaViewState extends State<FaturaView> {
  final Color grayColor = Color(0xFF93979E);
  final Color blackColor = Color(0xFF39404A);
  final contatoExpansionController = ExpandableController();
  final servicosExpansionController = ExpandableController();

  @override
  void initState() {
    print('JSON empresa:' + widget.fatura.empresa?.toJson().toString());
    print('JSON cliente:' + widget.fatura.cliente?.toJson().toString() ?? 'FUDEU');
    // print('JSON meioPagamento:' + widget.fatura.meioPagamento?.toJson().toString() ?? 'FUDEU');

    // print('JSON tipo:' + widget.fatura.tipo.toJson().toString());
    super.initState();
    contatoExpansionController.expanded = false;
    servicosExpansionController.expanded = false;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: _buildBody(context),
    );
  }

  Widget _buildBody(BuildContext context) {
    return Column(
      children: [
        Expanded(
            child: ListView(
          shrinkWrap: true,
          children: [
            _buildInformations(context),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: HelpBalloon(title: "Política de cancelamento", content: "De acordo com Lorem Ipsum, você pode cancelar sua Nota Fiscal até 5 após emití-lo."),
            ),
            SizedBox(
              height: 48,
            )
          ],
        ))
      ],
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      child: Column(
        children: [_buildHeaderStatus(context), _buildHeaderActions(context)],
      ),
    );
  }

  Future<void> _launchInBrowser(String url) async {
    print("URL $url");

    if (await canLaunch(url)) {
      await launch(
        url,
        forceSafariVC: false,
        forceWebView: false,
      );
    } else {
      throw 'Não foi possível acessar a url $url';
    }
  }

  Widget _buildHeaderActions(BuildContext context) {
    if (!widget.fatura.isFaturado) return Container();

    List<Widget> actions = [];
    Function(String) doDownload = (String url) async {
      await _launchInBrowser(url);
    };

    if (widget.fatura.hasNotaFiscal) {
      NotaFiscal nota = widget.fatura.notaFiscal;
      if (nota.urlDownloadPdf != null) {
        actions.add(_buildHeaderActionItem(context, label: "PDF", imagePath: "assets/pdf.png", onPressed: () => doDownload(nota.urlDownloadPdf)));
      }

      if (nota.urlDownloadXml != null) {
        actions.add(_buildHeaderActionItem(context, label: "XML", imagePath: "assets/xml.png", onPressed: () => doDownload(nota.urlDownloadXml)));
      }
    }

    if (widget.fatura.urlDownloadInvoice != null) {
      actions.add(_buildHeaderActionItem(context, label: "Recibo", imagePath: "assets/invoice.png", onPressed: () => doDownload(widget.fatura.urlDownloadInvoice)));
    }

    return Padding(
      padding: EdgeInsets.only(top: 16, left: 16, right: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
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
            decoration: BoxDecoration(color: Color(0xFFE9EEF6), borderRadius: BorderRadius.circular(50.0)),
            child: iconWidget,
          ),
          SizedBox(
            height: 8,
          ),
          Text(label != null ? label : 'label', style: Theme.of(context).textTheme.caption.copyWith(fontSize: 14)),
        ],
      ),
    );
  }

  String _getFaturaSubtitleText(Fatura fatura) {
    if (fatura.isNotaAutorizada) {
      NotaFiscal nota = fatura.notaFiscal;
      return "Número: ${nota.nfseNumero ?? "----"}";
    }

    if (fatura.isCancelado) return "Cancelamento realizado pelo usuário";
    if (fatura.isPendente) return "Aguardando prefeitura";
    if (fatura.isError) return fatura.mensagemError;

    return "";
  }

  Widget _buildHeaderStatus(BuildContext context) {
    String subtitleText = _getFaturaSubtitleText(widget.fatura);

    return Column(
      children: [
        Icon(
          widget.fatura.style.icon,
          color: widget.fatura.style.color,
          size: 48,
        ),
        SizedBox(
          height: 8,
        ),
        Text(widget.fatura.statusLabel != null ? widget.fatura.statusLabel : 'widget.fatura.statusLabel', style: Theme.of(context).textTheme.bodyText1.copyWith(color: widget.fatura.style.color)),
        SizedBox(
          height: 8,
        ),
        Text(subtitleText != null ? subtitleText : 'subtitleText', style: Theme.of(context).textTheme.caption),
      ],
    );
  }

  Widget _buildInformations(BuildContext context) {
    List<Widget> lines = [_buildHeader(context), _buildDotedLine(context)];

    if (widget.fatura?.cliente != null) {
      lines.add(_buildLine(context, icon: CaveoIcons.clientes, title: "Hospital", value: widget.fatura?.cliente?.nome));
      lines.add(Divider());
    }

    if (widget.fatura?.cliente != null && widget.fatura?.cliente?.financeiroNome != null) {
      lines.add(_buildExpandableLine(context,
          icon: CaveoIcons.clientes, title: "Contato Financeiro", value: widget.fatura?.cliente?.financeiroNome, expanded: _buildContatoFinanceiro(context), controller: contatoExpansionController));
      lines.add(Divider());
    }

    if (widget.fatura?.servicos != null && widget.fatura.servicosLength > 0) {
      lines.add(_buildExpandableLine(context,
          icon: CaveoIcons.plantao, title: "Serviços selecionados", value: widget.fatura?.servicosLength.toString(), expanded: _buildServicosList(context), controller: servicosExpansionController));
      lines.add(Divider());
    }

    if (widget.fatura?.valorServicos != null) {
      lines.add(_buildLine(context,
          icon: CaveoIcons.money,
          title: "Valor",
          value: widget.fatura?.valorServicosFormatado,
          valueStyle: Theme.of(context).textTheme.bodyText1.copyWith(fontWeight: FontWeight.bold, color: Color(0xFF0090FF))));
      lines.add(Divider());
    }

    if (widget.fatura?.dataVencimento != null) {
      lines.add(_buildLine(context, icon: CaveoIcons.calendar, title: "Vencimento", value: widget.fatura?.dataVencimentoFormatada));
      lines.add(Divider());
    }

    if (widget.fatura?.formaRecebimento != null) {
      lines.add(_buildLine(context,
          icon: CaveoIcons.cartao, title: "Recebimento", valueWidget: _buildRecebimento(context, formaRecebimento: widget.fatura?.formaRecebimento, meioPagamento: widget.fatura?.meioPagamento)));
      lines.add(Divider());
    }

    if (widget.fatura?.observacoes != null) {
      lines.add(_buildObservacoes(context, widget.fatura?.observacoes));
    }

    return Column(children: lines);
  }

  Widget _buildDotedLine(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16),
      child: DotsSeparator(
        height: 1,
        color: Color(0xFF93979E),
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

  Widget _buildLine(BuildContext context, {IconData icon, String title, String value, Widget valueWidget, TextStyle valueStyle, Widget trailing, bool breakLine = false}) {
    TextStyle textStyleValue = (valueStyle ?? Theme.of(context).textTheme.bodyText1.copyWith(color: blackColor));
    TextStyle textStyleTitle = textStyleValue.copyWith(color: grayColor);

    List<Widget> children = [];

    children.add(Icon(
      icon ?? Icons.home,
      color: grayColor,
    ));
    children.add(SizedBox(
      width: 8,
    ));

    final _titleWidget = Text(
      title != null ? title : 'title_x',
      style: textStyleTitle,
    );
    final _valueWidget = valueWidget != null ? valueWidget : Text(value, style: textStyleValue, textAlign: TextAlign.end);

    if (breakLine) {
      children.add(Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [_titleWidget, _valueWidget],
      ));
    } else {
      children.add(Expanded(child: _titleWidget));
      children.add(SizedBox(
        width: 22.0,
      ));
      children.add(Expanded(
        flex: 2,
        child: _valueWidget,
      ));
    }

    if (trailing != null) {
      children.add(trailing);
    }

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Row(
        children: children,
      ),
    );
  }

  Widget _buildContatoFinanceiro(BuildContext context) {
    final cliente = widget?.fatura?.cliente;
    List<Widget> infos = [];

    if (cliente?.financeiroTelefone != null) {
      infos.add(_buildContatoFinanceiroLine(context, icon: Icons.phone, value: cliente.financeiroTelefone));
    }

    if (cliente?.financeiroEmail != null) {
      infos.add(_buildContatoFinanceiroLine(context, icon: Icons.email_outlined, value: cliente.financeiroEmail));
    }

    if (infos.length == 0) return Container();

    return Container(
      padding: EdgeInsets.all(16),
      child: Column(children: infos),
    );
  }

  Widget _buildContatoFinanceiroLine(BuildContext context, {IconData icon, String value}) {
    TextStyle textStyleTitle = Theme.of(context).textTheme.bodyText1.copyWith(color: blackColor);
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
      padding: EdgeInsets.all(16),
      child: Column(
          children: servicos.map((servico) {
        return _buildServicosListItem(context, description: servico.descricao, date: servico.dataFormatada);
      }).toList()),
    );
  }

  Widget _buildServicosListItem(BuildContext context, {String description, String date}) {
    TextStyle textStyleTitle = Theme.of(context).textTheme.bodyText1.copyWith(color: blackColor, fontSize: 12);
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(
        description != null ? description : "SEM DESCRIÇÃO",
        style: textStyleTitle,
      ),
      Text(date != null ? date : 'date_x', style: textStyleTitle)
    ]);
  }

  Widget _buildObservacoes(BuildContext context, String text) {
    TextStyle textStyleValue = Theme.of(context).textTheme.bodyText1.copyWith(color: blackColor);
    TextStyle textStyleTitle = textStyleValue.copyWith(color: grayColor);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          Row(
            children: [
              Icon(
                Icons.ac_unit,
                color: grayColor,
              ),
              SizedBox(
                width: 8,
              ),
              Text(
                "Observações",
                style: textStyleTitle,
              )
            ],
          ),
          SizedBox(
            height: 8,
          ),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(color: Color(0xFFE9EEF6), borderRadius: BorderRadius.circular(8.0)),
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

      if (meioPagamento.dadosBancarios != "")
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
