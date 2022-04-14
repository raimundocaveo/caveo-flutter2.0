import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/constants/input_types.dart';
import '../../../../core/styles/colors/colors_app.dart';
import '../../../../core/styles/decorations/input_decoration_forms.dart';
import '../../../../shared/utils/app_text_styles.dart';

class InputFieldWidget extends StatefulWidget {
  final TextEditingController inputController;
  final String type;
  final List<TextInputFormatter> inputFormatters;

  final String titleInput;

  const InputFieldWidget({Key key, this.inputController, this.titleInput, this.inputFormatters, this.type})
      : super(key: key);

  @override
  State<InputFieldWidget> createState() => _InputFieldWidgetState();
}

class _InputFieldWidgetState extends State<InputFieldWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xfff1fafa),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.titleInput,
              style: TextStyles.labelPricePlantao,
            ),
            SizedBox(height: 10),
            _form(widget.type),
          ],
        ),
      ),
    );
  }

  Widget _form(String type) {
    switch (type) {
      case InputTypes.STRING:
        return TextFormField(
            onChanged: (text) {},
            controller: widget.inputController,
            style: TextStyles.labelTextinput,
            cursorColor: ColorsApp.baseBlue01,
            decoration: InputDecorationForms.outlineInputDecoration);
    }
  }
}
