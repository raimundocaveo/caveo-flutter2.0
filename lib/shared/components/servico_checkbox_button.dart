import 'package:caveo/shared/components/card_button.dart';
import 'package:caveo/shared/icons/caveo_icons_icons.dart';
import 'package:caveo/shared/models/servico_model.dart';
import 'package:flutter/material.dart';

class ServicoCheckboxButton extends StatefulWidget {
  final Servico servico;
  final bool checked;
  final Function(bool, Servico) onPressed;
  const ServicoCheckboxButton({this.servico, this.checked = false, this.onPressed});

  @override
  _ServicoCheckboxButtonState createState() => _ServicoCheckboxButtonState();
}

class _ServicoCheckboxButtonState extends State<ServicoCheckboxButton> {
  bool isChecked;

  @override
  void initState() {
    super.initState();
    isChecked = widget.checked;
  }

  String _buildSubtitelString() {
    final subtitle = [
      if (widget.servico.descricao != null) widget.servico.descricao,
      if (widget.servico.observacoes != null) widget.servico.observacoes,
      if (widget.servico.tipo.descricao != null) widget.servico.tipo.descricao,
    ].where((element) => element != null).join(' - ');
    return subtitle.toString();
  }

  void _verifyDateForSelect(){
    if (DateTime.now().isAfter(DateTime.parse(widget.servico.data))) {
      setState(() {
        isChecked = !isChecked;
      });
    }

    if (widget.onPressed != null) {
      widget.onPressed(isChecked, widget.servico);
    }
  }

  @override
  Widget build(BuildContext context) {
    return CardButton(
      borderless: true,
      trailing: Container(),
      iconDecoration: BoxDecoration(),
      icon: Icon(
        isChecked ? CaveoIcons.checked : CaveoIcons.check_empty,
        color: Theme.of(context).colorScheme.secondary,
      ),
      labelText: widget.servico.dataFormatada,
      subtitleText: _buildSubtitelString(),
      onPressed: () =>  _verifyDateForSelect(),
    );
  }
}
