import 'package:flutter/widgets.dart';

import '../../../support/utils/constants.dart';
import 'document_select_widget.dart';

class DocumentsListWidget extends StatefulWidget {
  const DocumentsListWidget({super.key});

  @override
  State<DocumentsListWidget> createState() => _DocumentsListWidgetState();
}

class _DocumentsListWidgetState extends State<DocumentsListWidget> {
  @override
  Widget build(BuildContext context) {
    return const Flex(
      direction: Axis.horizontal,
      children: [
        Flexible(
            child: DocumentSelectWidget(
                path: Constants.cnhPath,
                description: 'Carteira de motorista (CNH)')),
        SizedBox(width: 12),
        Flexible(
            child: DocumentSelectWidget(
                path: Constants.rgPath,
                description: 'Carteira de identidade (RG)')),
      ],
    );
  }
}
