import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../../../design-system/ui/button.dart';
import '../../../../../../../design-system/ui/text_input/outline_text_input.dart';
import '../../../../../../../design-system/ui/text_input/text_input.dart';
import '../../view_models/legal_resume_viewmodel.dart';
import '../widgets/legal_resume_edit_scaffold_widget.dart';

class PhysicalAddressScreen extends StatefulWidget {
  const PhysicalAddressScreen({super.key});

  @override
  State<PhysicalAddressScreen> createState() => _PhysicalAddressScreenState();
}

class _PhysicalAddressScreenState extends State<PhysicalAddressScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<LegalResumeViewModel>();

    return LegalResumeEditScaffoldWidget(
      title: 'Endereço do responsável pela empresa',
      body: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            OutlineTextInput(
              hintText: 'CEP',
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  flex: 3,
                  child: OutlineTextInput(
                    hintText: 'Endereço',
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  flex: 1,
                  child: OutlineTextInput(
                    hintText: 'Número',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            OutlineTextInput(
              hintText: 'Complemento (opcional)',
              helperText: 'Como bloco, casa, etc',
            ),
            const SizedBox(height: 16),
            OutlineTextInput(
              hintText: 'Bairro',
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: OutlineTextInput(
                    hintText: 'Cidade',
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: OutlineTextInput(
                    hintText: 'Estado',
                  ),
                ),
              ],
            )
          ],
        ),
      ),
      footer: ButtonWidget(
        text: 'Confirmar',
        onPressed: () {},
      ),
    );
  }
}
