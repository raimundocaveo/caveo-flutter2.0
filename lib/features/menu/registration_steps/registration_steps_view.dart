import 'package:flutter/material.dart';
import 'package:pdfx/pdfx.dart';

import '../../../shared/utils/gradients.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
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
          SizedBox(
            height: double.maxFinite,
            width: double.maxFinite,
            child: CustomPaint(painter: CurvePainter()),
          ),
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: const [
                  SizedBox(
                    height: 100,
                  ),
                  Step(label: 'Coleta de documentos e emissão de certificado PF'),
                  Step(label: 'CNPJ aberto'),
                  Step(label: 'Inicio do processo de regularização do CNPJ'),
                  Step(label: 'Emissão de certificado PJ'),
                  Step(label: 'Cadastro da empresa do CRM'),
                  Step(label: 'Cadastro da empresa no hospital'),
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
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          Row(
            children: [
              const SizedBox(
                width: 20,
              ),
              Flexible(
                child: Container(
                  constraints: const BoxConstraints(minHeight: 55),
                  decoration: const BoxDecoration(
                    color: ApplicationColors.baseBlue01,
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(24),
                      bottomRight: Radius.circular(24),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 8),
                    child: Align(
                      child: Text(
                        label,
                        style: ApplicationTypography.poppinsMediumWhite(14),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          CustomPaint(
            painter: CirclePainter(),
            child: const Padding(
              padding: EdgeInsets.all(4),
              child: Icon(
                Icons.star_border,
                size: 50,
                color: ApplicationColors.baseBlue01,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CirclePainter extends CustomPainter {
  final _paintOut = Paint()
    ..color = ApplicationColors.baseBlue01
    ..strokeWidth = 10
    ..style = PaintingStyle.stroke;

  final _paintInner = Paint()
    ..color = ApplicationColors.white
    ..style = PaintingStyle.fill;

  @override
  void paint(Canvas canvas, Size size) {
    // canvas.drawCircle(Offset.zero, 40, _paintt);
    // canvas.drawCircle(Offset.zero, 30, _paintOut);

    // canvas.drawCircle(Offset.zero, 30, _paintInner);

    canvas.drawOval(
      Rect.fromLTWH(0, 0, size.width, size.height),
      _paintOut,
    );

    canvas.drawOval(
      Rect.fromLTWH(0, 0, size.width, size.height),
      _paintInner,
    );
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class CurvePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = ApplicationColors.baseBlue02
      ..strokeWidth = 15;

    final path = Path();

    path.moveTo(0, size.height * 0.7);
    path.quadraticBezierTo(size.width * 0.25, size.height * 0.7, size.width * 0.5, size.height * 0.8);
    path.quadraticBezierTo(size.width * 0.75, size.height * 0.9, size.width * 1.0, size.height * 0.8);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return true;
  }
}
