import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../../../design-system/ui/button.dart';
import '../../../../../../design-system/ui/checkbox/checkbox.dart';
import '../view_models/legal_resume_viewmodel.dart';
import 'widgets/legal_resume_edit_scaffold_widget.dart';

class PartnersScreen extends StatefulWidget {
  const PartnersScreen({super.key});

  @override
  State<PartnersScreen> createState() => _PartnersScreenState();
}

class _PartnersScreenState extends State<PartnersScreen> {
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
      description:
          'Informe abaixo a quantidade de sócios que a sua empresa possuirá.',
      body: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CheckboxWidget(
              side: CheckboxSide.right,
              isChecked: !_hasOtherPartners,
              text: 'Não há outros sócios',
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
              text: 'Mais de um sócio',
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

              context.pop();
            },
          );
        },
      ),
    );
  }
}
