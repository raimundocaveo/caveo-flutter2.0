import 'package:flutter/material.dart';

import '../../../support/extensions/double_formatter.dart';
import '../icons/caveo_icons_icons.dart';
import '../models/servico_model.dart';
import 'card_button.dart';

class ServicoCheckboxButton extends StatefulWidget {
  final Servico servico;
  final bool checked;
  final Function(bool, Servico) onPressed;

  const ServicoCheckboxButton({
    super.key,
    required this.servico,
    this.checked = false,
    required this.onPressed,
  });

  @override
  _ServicoCheckboxButtonState createState() => _ServicoCheckboxButtonState();
}

class _ServicoCheckboxButtonState extends State<ServicoCheckboxButton> {
  bool isChecked = true;

  @override
  void initState() {
    super.initState();
    isChecked = widget.checked;
  }

  String _buildSubtitelString() {
    final subtitle = [
      if (widget.servico.descricao?.isNotEmpty ?? false) widget.servico.descricao,
      if (widget.servico.observacoes?.isNotEmpty ?? false) widget.servico.observacoes,
      if (widget.servico.tipo?.description?.isNotEmpty ?? false) widget.servico.tipo!.description,
    ].where((element) => element != null).join(' - ');
    return subtitle.toString();
  }

  void _verifyDateForSelect() {
    if (DateTime.now().isAfter(DateTime.parse(widget.servico.data!))) {
      setState(() {
        isChecked = !isChecked;
      });
    }

    widget.onPressed(isChecked, widget.servico);
  }

  @override
  Widget build(BuildContext context) {
    return CardButton(
      borderless: true,
      trailing: _hasServiceValue,
      iconDecoration: const BoxDecoration(),
      icon: Icon(
        isChecked ? CaveoIcons.checked : CaveoIcons.checkEmpty,
        color: Theme.of(context).colorScheme.secondary,
      ),
      labelText: widget.servico.dataFormatada,
      subtitleText: _buildSubtitelString(),
      onPressed: () => _verifyDateForSelect(),
    );
  }

  Widget get _hasServiceValue {
    final condition = widget.servico.valorServico;

    if (condition != 0) return Text(widget.servico.valorServico?.toMoney() ?? '');

    return Container();
  }
}
