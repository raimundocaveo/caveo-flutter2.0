import 'package:caveo/shared/components/dots_separator.dart';
import 'package:caveo/shared/icons/caveo_icons_icons.dart';
import 'package:caveo/shared/models/fatura_model.dart';
import 'package:flutter/material.dart';

class FaturaView extends StatelessWidget {
  final Fatura fatura;

  const FaturaView({Key key, this.fatura}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: _buildBody(context),
    );
  }

  Widget _buildBody(BuildContext context) {
    return Column(
      children: [_buildInformations(context)],
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      child: Column(
        children: [
          _buildHeaderStatus(context),
          _buildHeaderActions(context)
        ],
      ),
    );
  }

  Widget _buildHeaderActions(BuildContext context) {
     if(!fatura.isFaturado) return Container();

    return Padding(
      padding: EdgeInsets.only(top: 16, left: 16, right: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildHeaderActionItem(context,
              label: "PDF", imagePath: "assets/pdf.png"),
          _buildHeaderActionItem(context,
              label: "XML", imagePath: "assets/xml.png"),
          _buildHeaderActionItem(context,
              label: "Recibo", imagePath: "assets/invoice.png"),
        ],
      ),
    );
  }

  Widget _buildHeaderActionItem(BuildContext context,
      {String label, String imagePath, Function onPressed}) {
    Widget iconWidget;

    iconWidget = Image(image: AssetImage(imagePath));

    return GestureDetector(
      onTap: onPressed,
      child: Column(
        children: [
          Container(
            width: 48.0,
            height: 48.0,
            decoration: BoxDecoration(
                color: Color(0xFFE9EEF6),
                borderRadius: BorderRadius.circular(50.0)),
            child: iconWidget,
          ),
          SizedBox(
            height: 8,
          ),
          Text(label, style: Theme.of(context).textTheme.caption.copyWith(fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildHeaderStatus(BuildContext context) {
    return Column(
      children: [
        Icon(
          fatura.style.icon,
          color: fatura.style.color,
          size: 48,
        ),
        SizedBox(
          height: 8,
        ),
        Text(fatura.statusLabel,
            style: Theme.of(context)
                .textTheme
                .bodyText1
                .copyWith(color: fatura.style.color)),
        SizedBox(
          height: 8,
        ),
        Text("Aguardando prefeirura",
            style: Theme.of(context).textTheme.caption),
      ],
    );
  }

  Widget _buildInformations(BuildContext context) {
    List<Widget> lines = [_buildHeader(context), _buildDotedLine(context)];

    if (fatura?.cliente != null) {
      lines.add(_buildLine(context,
          icon: CaveoIcons.clientes,
          title: "Hospital",
          value: fatura?.cliente?.nome));
    }

    if (fatura?.valorServicos != null) {
      lines.add(_buildLine(context,
          icon: CaveoIcons.money,
          title: "Valor",
          value: fatura?.valorServicosFormatado));
    }

    if (fatura?.dataVencimento != null) {
      lines.add(_buildLine(context,
          icon: CaveoIcons.calendar,
          title: "Vencimento",
          value: fatura?.dataVencimentoFormatada));
    }

    if (fatura?.meioPagamento != null) {
      lines.add(_buildLine(context,
          icon: CaveoIcons.cartao,
          title: "Recebimento",
          value: fatura?.meioPagamento?.nome));
    }

    if (fatura?.observacoes != null) {
      lines.add(_buildLine(context,
          icon: CaveoIcons.cartao,
          title: "Observações",
          value: fatura?.observacoes));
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

  Widget _buildLine(BuildContext context,
      {IconData icon,
      String title,
      String value,
      TextStyle valueStyle,
      bool breakLine = false}) {
    Color grayColor = Color(0xFF93979E);
    Color blackColor = Color(0xFF39404A);

    TextStyle textStyleValue = (valueStyle ??
        Theme.of(context).textTheme.bodyText1.copyWith(color: blackColor));
    TextStyle textStyleTitle = textStyleValue.copyWith(color: grayColor);

    List<Widget> children = [];

    children.add(Icon(
      icon ?? Icons.home,
      color: grayColor,
    ));

    final _titleWidget = Text(
      title,
      style: textStyleTitle,
    );
    final _valueWidget =
        Text(value, style: textStyleValue, textAlign: TextAlign.end);

    if (breakLine) {
      children.add(Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [_titleWidget, _valueWidget],
      ));
    } else {
      children.add(Expanded(child: _titleWidget));
      children.add(SizedBox(
        width: 32.0,
      ));
      children.add(Expanded(
        flex: 2,
        child: _valueWidget,
      ));
    }

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Row(
        children: children,
      ),
    );
  }
}
