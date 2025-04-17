import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

import '../../../../../../support/utils/constants.dart';
import '../domain/entities/personal_identification_model.dart';
import '../view_models/personal_identification_viewmodel.dart';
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
    final viewModel = context.watch<PersonalIdentificationViewModel>();

    return Flex(
      direction: Axis.horizontal,
      children: [
        Flexible(
            child: GestureDetector(
          onTap: () =>
              viewModel.changeDocumentType(DocumentType.drivingLicense),
          child: PersonalDocumentSelectWidget(
            isSelected: viewModel.isDrivingLicense,
            path: Constants.cnhPath,
            description: 'Carteira de motorista (CNH)',
          ),
        )),
        const SizedBox(width: 12),
        Flexible(
          child: GestureDetector(
            onTap: () => viewModel.changeDocumentType(DocumentType.idCard),
            child: PersonalDocumentSelectWidget(
              isSelected: viewModel.isIdCard,
              path: Constants.rgPath,
              description: 'Carteira de identidade (RG)',
            ),
          ),
        ),
      ],
    );
  }
}
