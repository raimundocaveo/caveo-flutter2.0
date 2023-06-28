import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../features/services/di/service_factory.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../components/form_view.dart';
import '../../../components/rounded_button.dart';
import '../../../icons/caveo_icons_icons.dart';
import '../../../models/servico_model.dart';
import '../../../utils/currency _input_formatter.dart';
import '../../../utils/currency_format.dart';
import '../../../utils/date_format_utils.dart';
import '../../../utils/string_utils.dart';
import '../../../utils/tipo_icon_map.dart';

class ServicoValorForm extends StatefulWidget {
  final bool editMode;
  final Servico servico;
  final title = 'Qual o valor?';

  const ServicoValorForm({super.key, required this.servico, this.editMode = false});

  @override
  ServicoValorFormState createState() => ServicoValorFormState();
}

class ServicoValorFormState extends State<ServicoValorForm> {
  final _formKey = GlobalKey<FormState>();
  final fieldController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return FormView(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      pageTitle: 'Serviços',
      content: Expanded(
        child: Column(
          children: [
            _buildInfoHeader(),
            _buildDescricaoField(),
            const Spacer(),
          ],
        ),
      ),
      floatingActionButton: buildContinueButton(context),
      title: widget.title,
    );
  }

  @override
  void dispose() {
    fieldController.dispose();
    super.dispose();
  }

  void submit() {
    final tempServico = widget.servico;

    if (fieldController.text == '') {
      fieldController.text = 'R\$ 0,00';
    }
    tempServico.valorServico = CurrencyFormat.removeCurrencyPattern(fieldController.text);

    if (widget.editMode) {
      Navigator.pop(context, tempServico.valorServico);
    } else {
      Navigator.pushNamed(context, ServiceFactory.selectColor, arguments: tempServico);
      // Navigator.push(context, MaterialPageRoute(builder: (context) => ServicoColorForm(servico: tempServico)));
    }
  }

  Widget buildContinueButton(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: RoundedButton(
        label: 'Continuar',
        onPressed: () {
          submit();
        },
      ),
    );
  }

  Widget _buildInfoHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [_buildDateLabel(), _buildTypeChip()],
          ),
          const SizedBox(height: 12.0),
          Row(
            children: [
              const Icon(CaveoIcons.clientes, size: 18),
              const SizedBox(width: 4),
              Text(
                StringUtils.getTheFirstTwoWordsOfASentence(widget.servico.cliente!.name, 3),
                style: AppFonts.golosTextRegular(15, AppColors.grey01),
              ),
              const SizedBox(width: 12.0),
              Flexible(
                child: Text(
                  widget.servico.descricao ?? '',
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        color: Theme.of(context).textTheme.displaySmall!.color,
                      ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTypeChip() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.0),
        color: Colors.grey.shade300,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
        child: Row(
          children: [
            Icon(
              TipoIcons.icon[widget.servico.tipo!.description],
              size: 16.0,
              color: Theme.of(context).colorScheme.secondary,
            ),
            const SizedBox(width: 8.0),
            Text(
              widget.servico.tipo!.description!,
              style: AppFonts.golosTextRegular(15, AppColors.darkGrey)
                  .copyWith(color: Theme.of(context).colorScheme.secondary),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateLabel() {
    return Row(
      children: [
        Icon(
          Icons.circle,
          size: 16.0,
          color: Theme.of(context).colorScheme.secondary,
        ),
        const SizedBox(width: 8.0),
        Text(
          DateFormatUtils.dMMMY(widget.servico.data!)!,
          style: AppFonts.golosTextRegular(15, AppColors.darkGrey)
              .copyWith(color: Theme.of(context).colorScheme.secondary),
        )
      ],
    );
  }

  Widget _buildDescricaoField() {
    return Form(
      key: _formKey,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14.0),
        child: TextFormField(
          controller: fieldController,
          inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.digitsOnly, CurrencyInputFormatter()],
          style: AppFonts.golosTextRegular(18, AppColors.grey01),
          cursorColor: Theme.of(context).primaryColor,
          decoration: InputDecoration(
            hintText: 'R\$ 0,00',
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Theme.of(context).primaryColor),
            ),
            border: const UnderlineInputBorder(
              borderSide: BorderSide(color: Color(0xff999999)),
            ),
            errorBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Theme.of(context).colorScheme.error),
            ),
            focusedErrorBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Theme.of(context).colorScheme.error),
            ),
          ),
          textInputAction: TextInputAction.done,
          keyboardType: TextInputType.number,
          minLines: 1,
        ),
      ),
    );
  }
}
