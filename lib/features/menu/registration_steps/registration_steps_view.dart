import 'package:flutter/material.dart';
import 'package:pdfx/pdfx.dart';

import '../../../shared/utils/gradients.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/styles/decorations/box_decorations.dart';
import '../../../support/utils/localize.dart';

abstract class RegistrationStepsViewModelProtocol extends ChangeNotifier {
  PdfController get controller;
}

class RegistrationStepsView<ViewModel extends RegistrationStepsViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const RegistrationStepsView({Key key, this.viewModel}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: Text(
          l10n.cadastralStatus,
          style: ApplicationTypography.appbarText,
        ),
        flexibleSpace: Container(decoration: CaveoGradients.baseGradient(context)),
      ),
      body: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            decoration: BoxDecorationApp.baseGradientBackground,
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 300,
              color: ApplicationColors.white,
            ),
          ),
          Container(
            decoration: BoxDecorationApp.containerTopRounded,
            height: double.maxFinite,
            width: double.maxFinite,
            child: CustomPaint(painter: CurvePainter()),
          ),
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(height: 20),
                  Text(
                    'Processo de abertura de empresa',
                    style: ApplicationTypography.poppinsSemiBoldDarkGray(18),
                    textAlign: TextAlign.left,
                  ),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      CustomPaint(
                        painter: DrawDottedhorizontalline(),
                        size: const Size(558, 508),
                      ),
                      Column(
                        children: const [
                          Step(label: 'Coleta de documentos e emissão de certificado PF'),
                          Step(label: 'CNPJ aberto'),
                          Step(label: 'Inicio do processo de regularização do CNPJ'),
                          Step(label: 'Emissão de certificado PJ'),
                          Step(label: 'Cadastro da empresa do CRM'),
                          Step(label: 'Cadastro da empresa no hospital'),
                          Step(label: 'Inicio do processo de regularização do CNPJ'),
                        ],
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class Step extends StatelessWidget {
  final String label;

  const Step({
    Key key,
    this.label,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          CustomPaint(painter: CirclePainter()),
          Container(
            width: 20,
          ),
          const Icon(
            Icons.star_border,
            size: 50,
            color: ApplicationColors.baseBlue01,
          ),
          Flexible(
            child: Container(
              constraints: const BoxConstraints(minHeight: 40),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    label,
                    style: ApplicationTypography.poppinsMediumDarkGray(14),
                    textAlign: TextAlign.left,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CurvePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xffeef1f9)
      ..strokeWidth = 15;

    final path = Path();

    path.moveTo(0, size.height * 0.4);
    path.quadraticBezierTo(size.width * 0.25, size.height * 0.77, size.width * 1, size.height * 0.6);
    //path.quadraticBezierTo(size.width * 0.75, size.height * 0.9, size.width * 1, size.height * 0.55);

    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return true;
  }
}

class CirclePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.lightGreen;

    canvas.drawCircle(Offset.zero, 8, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return true;
  }
}

class DrawDottedhorizontalline extends CustomPainter {
  Paint _paint;
  DrawDottedhorizontalline() {
    _paint = Paint();
    _paint.color = Colors.black26; //dots color
    _paint.strokeWidth = 4; //dots thickness
    _paint.strokeCap = StrokeCap.round; //dots corner edges
  }

  @override
  void paint(Canvas canvas, Size size) {
    for (var i = -0.0; i < size.height; i += 12) {
      // 15 is space between dots
      if (i % 2 == 0) {
        canvas.drawCircle(Offset(0.0, i), 3, _paint);
        // canvas.drawLine(Offset(0.0, i), Offset(0.0, i + 8), _paint);
      }
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return false;
  }
}
