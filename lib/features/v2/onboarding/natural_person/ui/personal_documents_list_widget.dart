import 'package:flutter/widgets.dart';

import '../../../../../support/utils/constants.dart';
import 'personal_document_select_widget.dart';

class PersonalDocumentsListWidget extends StatefulWidget {
  const PersonalDocumentsListWidget({super.key});

  @override
  State<PersonalDocumentsListWidget> createState() =>
      _PersonalDocumentsListWidgetState();
}

class _PersonalDocumentsListWidgetState
    extends State<PersonalDocumentsListWidget> {
  @override
  Widget build(BuildContext context) {
    return const Flex(
      direction: Axis.horizontal,
      children: [
        Flexible(
            child: PersonalDocumentSelectWidget(
                path: Constants.cnhPath,
                description: 'Carteira de motorista (CNH)')),
        SizedBox(width: 12),
        Flexible(
            child: PersonalDocumentSelectWidget(
                path: Constants.rgPath,
                description: 'Carteira de identidade (RG)')),
      ],
    );
  }
}
