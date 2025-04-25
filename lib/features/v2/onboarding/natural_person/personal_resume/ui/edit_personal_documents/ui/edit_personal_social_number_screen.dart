import 'package:flutter/material.dart';
import '../../../../../../../../design-system/ui/text_input/outline_text_input.dart';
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
      title: 'Número de CPF',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UnderlineTextInput(
            hintText: 'Teste',
            helperText:
                'Digite do mesmo jeito que está em seus documentos de identidade.',
            rightIcon: Icon(Icons.check),
            onTapIcon: () {},
          ),
          const SizedBox(
            height: 20,
          ),
          UnderlineTextInput(
            loading: false,
            hintText: 'Teste',
            helperText:
                'Digite do mesmo jeito que está em seus documentos de identidade.',
            leftIcon: const Icon(Icons.check),
          ),
          const SizedBox(
            height: 20,
          ),
          OutlineTextInput(
            hintText: 'Teste',
            helperText:
                'Digite do mesmo jeito que está em seus documentos de identidade.',
            rightIcon: const Icon(Icons.check),
          ),
          const SizedBox(
            height: 20,
          ),
          OutlineTextInput(
            loading: false,
            leftIcon: const Icon(Icons.check),
            hintText: 'Teste',
            helperText:
                'Digite do mesmo jeito que está em seus documentos de identidade.',
            rightIcon: const Icon(Icons.check),
            onTapIcon: () {},
          ),
        ],
      ),
    );
  }
}
