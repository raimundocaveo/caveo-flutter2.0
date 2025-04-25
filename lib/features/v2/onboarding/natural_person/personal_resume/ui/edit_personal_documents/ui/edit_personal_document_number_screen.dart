import 'package:flutter/material.dart';

import '../../../../../../../../design-system/ui/button.dart';
import '../../../../../../../../design-system/ui/text_input/underline_text_input.dart';
import '../../personal_edit_scaffold.dart';

class EditPersonalDocumentNumberScreen extends StatefulWidget {
  const EditPersonalDocumentNumberScreen({super.key});

  @override
  State<EditPersonalDocumentNumberScreen> createState() =>
      _EditPersonalDocumentNumberScreenState();
}

class _EditPersonalDocumentNumberScreenState
    extends State<EditPersonalDocumentNumberScreen> {
  @override
  Widget build(BuildContext context) {
    return PersonalEditScaffoldWidget(
      title: 'Documento de identificação (RG)',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UnderlineTextInput(
            hintText: 'RG',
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
