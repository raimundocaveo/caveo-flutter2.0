import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../../../../design-system/ui/button.dart';
import '../../../../../../../../design-system/ui/checkbox/checkbox.dart';
import '../../../view_models/legal_resume_viewmodel.dart';
import '../../legal_resume_edit_scaffold_widget.dart';

class EditPartnersScreen extends StatefulWidget {
  const EditPartnersScreen({super.key});

  @override
  State<EditPartnersScreen> createState() => _EditPartnersScreenState();
}

class _EditPartnersScreenState extends State<EditPartnersScreen> {
  late LegalResumeViewModel _viewModel;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool _hasOtherPartners = false;

  @override
  void initState() {
    super.initState();

    _viewModel = Provider.of<LegalResumeViewModel>(context, listen: false);

    _hasOtherPartners = _viewModel.hasOtherPartners;
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<LegalResumeViewModel>();

    return LegalResumeEditScaffoldWidget(
      title: 'Sócios da empresa',
      body: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CheckboxWidget(
              side: CheckboxSide.right,
              isChecked: !_hasOtherPartners,
              text: 'Não incluir sócios',
              onChanged: (value) {
                setState(() {
                  _hasOtherPartners = false;
                });
              },
            ),
            const SizedBox(height: 16),
            CheckboxWidget(
              side: CheckboxSide.right,
              isChecked: _hasOtherPartners,
              text: 'Minha empresa terá um ou mais sócios',
              onChanged: (value) {
                setState(() {
                  _hasOtherPartners = true;
                });
              },
            ),
          ],
        ),
      ),
      footer: ListenableBuilder(
        listenable: Listenable.merge([
          viewModel,
          ValueNotifier(_hasOtherPartners),
        ]),
        builder: (context, child) {
          return ButtonWidget(
            text: 'Confirmar',
            onPressed: () {
              viewModel.updateHasOtherPartners(
                _hasOtherPartners,
              );

              Navigator.pop(context);
            },
          );
        },
      ),
    );
  }
}
