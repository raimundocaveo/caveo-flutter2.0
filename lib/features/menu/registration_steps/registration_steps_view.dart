import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../shared/utils/gradients.dart';
import '../../../support/placeholders/empty_placeholder.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/styles/decorations/box_decorations.dart';
import '../../../support/utils/localize.dart';
import 'components/ripple.dart';
import 'registration_steps_view_model.dart';

abstract class RegistrationStepsViewModelProtocol extends ChangeNotifier {
  bool get isEmpty;
  bool get isLoading;
  List<StageRegistration> get steps;
  Future<void> onRefresh();
}

class RegistrationStepsView<ViewModel extends RegistrationStepsViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const RegistrationStepsView({Key key, this.viewModel}) : super(key: key);

  List<Widget> get _steps {
    var count = 0;
    final widget = viewModel.steps.map((e) {
      count++;
      return Step(
        label: e.title,
        state: e.state,
        icPath: e.iconName,
        isFinal: count == 7 ? true : false,
      );
    }).toList();

    return widget;
  }

  Widget get _selectBackgroundCurve {
    if (viewModel.isEmpty) return null;

    return CustomPaint(painter: CurveBackground());
  }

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
        children: [
          Container(
            decoration: BoxDecorationApp.baseGradientBackground,
          ),
          Container(
            height: double.maxFinite,
            width: double.maxFinite,
            decoration: BoxDecorationApp.containerTopRounded,
            child: _selectBackgroundCurve,
          ),
          AnimatedBuilder(
            animation: viewModel,
            builder: (_, __) {
              if (viewModel.isLoading) {
                return const LoadingPlaceholder();
              }

              if (viewModel.isEmpty) {
                return EmptyPlaceholder(message: l10n.youDoNotYetHaveRegistrationStatus);
              }

              return RefreshIndicator(
                onRefresh: viewModel.onRefresh,
                child: AnimatedBuilder(
                  animation: viewModel,
                  builder: (_, __) {
                    return ListView(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      children: [
                        Container(height: 20),
                        Text(
                          'Processo de abertura de empresa',
                          style: ApplicationTypography.poppinsSemiBoldDarkGray(18),
                        ),
                        Container(height: 20),
                        const Divider(),
                        Container(height: 20),
                        Column(children: _steps),
                      ],
                    );
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Step extends StatelessWidget {
  final bool isFinal;
  final bool isDisable;
  final StageState state;
  final String label;
  final String icPath;

  const Step({
    Key key,
    this.label,
    this.isFinal = false,
    this.isDisable = true,
    this.state,
    this.icPath,
  }) : super(key: key);

  Color _selectColor(Color color) {
    if (state == StageState.notCompleted) return color.withOpacity(0.2);
    return color;
  }

  TextStyle _selectTextStyle(TextStyle style) {
    if (state == StageState.notCompleted) {
      return style.copyWith(color: ApplicationColors.darkGray.withOpacity(0.2));
    }
    return style;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          Column(
            children: [
              Ripples(state: state),
              CustomPaint(painter: DrawDottedhorizontalline(isFinal: isFinal)),
            ],
          ),
          Container(
            width: 10,
          ),
          SvgPicture.asset(
            icPath,
            height: 35,
            color: _selectColor(ApplicationColors.baseBlue01),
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
                    style: _selectTextStyle(ApplicationTypography.poppinsMediumDarkGray(14)),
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

class CurveBackground extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xffeef1f9)
      ..strokeWidth = 15;

    final path = Path();

    path.moveTo(0, size.height * 0.4);
    path.quadraticBezierTo(size.width * 0.25, size.height * 0.77, size.width * 1, size.height * 0.6);

    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return true;
  }
}

class DrawDottedhorizontalline extends CustomPainter {
  final bool isFinal;
  final Icon icon;
  DrawDottedhorizontalline({this.icon, this.isFinal = false});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black26
      ..strokeWidth = 15;

    if (!isFinal) {
      for (var i = 0.0; i < 40; i += 15) {
        canvas.drawCircle(Offset(0.0, i + 12), 3, paint);
      }
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return false;
  }
}
