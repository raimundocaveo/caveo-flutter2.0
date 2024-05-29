import 'package:flutter/material.dart';

import '../../support/components/custom_painter/rounded_bottom_path.dart';
import '../../support/components/default_scroll_view.dart';
import '../../support/styles/app_colors.dart';
import '../../support/styles/app_fonts.dart';
import '../../support/utils/constants.dart';
import '../../support/utils/svg_viewer.dart';
import '../onboarding/components/rounded_button.dart';

abstract class NpsProtocol with ChangeNotifier {
  double get npsValue;
  void onNpsChanged(double value);
}

class NpsView extends StatefulWidget {
  final NpsProtocol viewModel;

  const NpsView({super.key, required this.viewModel});

  @override
  State<NpsView> createState() => _NpsViewState();
}

class _NpsViewState extends State<NpsView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGrey03,
      appBar: AppBar(
        surfaceTintColor: AppColors.transparent,
        title: Text(
          'Avaliar',
          style: AppFonts.golosTextMedium(16, AppColors.black),
        ),
        centerTitle: true,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            height: 52,
            width: 52,
            margin: const EdgeInsets.only(top: 8, left: 24),
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.whiteGrey,
            ),
            child: const SvgViewer(
              assetPath: Constants.icArrowBack,
              color: AppColors.darkGrey01,
            ),
          ),
        ),
      ),
      body: DefaultScrollView(
        child: ListenableBuilder(
            listenable: widget.viewModel,
            builder: (_, __) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ClipPath(
                    clipper: RoundedBottomPath(),
                    child: Container(
                      height: 304,
                      color: AppColors.white,
                      padding: const EdgeInsets.all(16),
                      child: const SvgViewer(assetPath: Constants.imgEvaluatePath),
                    ),
                  ),
                  const SizedBox(height: 32),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          'Em uma escala de 0 a 10, qual é a chance de você indicar a Caveo para alguém?',
                          style: AppFonts.golosTextRegular(15, AppColors.grey),
                        ),
                        const SizedBox(height: 16),
                        Slider(
                          max: 10,
                          divisions: 10,
                          activeColor: AppColors.blueHight,
                          inactiveColor: AppColors.lightGrey80,
                          value: widget.viewModel.npsValue,
                          onChanged: widget.viewModel.onNpsChanged,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: List.generate(11, (index) => Text('$index')),
                          ),
                        ),
                        const SizedBox(height: 24),
                        const Divider(color: AppColors.lightGrey80),
                        const SizedBox(height: 16),
                        Text(
                          'Deixe um comentário para nós (Opcional)',
                          style: AppFonts.golosTextRegular(15, AppColors.grey),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          maxLines: 3,
                          decoration: InputDecoration(
                            hintText: 'Escreva aqui ...',
                            contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: const BorderSide(color: AppColors.grey),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: const BorderSide(color: AppColors.lightGrey),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: const BorderSide(color: AppColors.blueHight),
                            ),
                          ),
                          onChanged: (_) {},
                        ),
                        const SizedBox(height: 24),
                        RoundedButton(
                          onTap: () {},
                          label: 'Enviar',
                          isDisabled: false,
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  )
                ],
              );
            }),
      ),
    );
  }
}
