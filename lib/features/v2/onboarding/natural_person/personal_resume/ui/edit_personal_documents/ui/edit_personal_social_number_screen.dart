import 'package:flutter/material.dart';
import '../../../../../../../../design-system/ui/button.dart';
import '../../../../../../../../design-system/ui/text_input/underline_text_input.dart';
import '../../personal_edit_scaffold.dart';

class EditPersonalSocialNumberScreen extends StatefulWidget {
  const EditPersonalSocialNumberScreen({super.key});

  @override
  State<EditPersonalSocialNumberScreen> createState() =>
      _EditPersonalSocialNumberScreenState();
}

class _EditPersonalSocialNumberScreenState
    extends State<EditPersonalSocialNumberScreen> {
  @override
  Widget build(BuildContext context) {
    return PersonalEditScaffoldWidget(
      title: 'CPF',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UnderlineTextInput(
            hintText: 'CPF',
            helperText:
                'Digite do mesmo jeito que está em seus documentos de identidade.',
            rightIcon: const Icon(Icons.close_outlined),
            onTapIcon: () {},
          ),
          const SizedBox(
            height: 20,
          ),
        ],
      ),
      footer: ButtonWidget(text: 'Confirmar', onPressed: () {}),
    );
  }
}
