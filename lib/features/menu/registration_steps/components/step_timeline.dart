import 'package:flutter/widgets.dart';

import '../../../../support/components/custom_painter/vertical_dotted_line.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/styles/application_colors.dart';
import '../../../../support/utils/svg_viewer.dart';
import '../models/stage_registration.dart';
import 'animated_indicator.dart';

class StepTimeline extends StatelessWidget {
  final bool isEndTimeline;
  final String? label;
  final String? icPath;
  final StageState? state;

  const StepTimeline({
    super.key,
    this.label,
    this.state,
    this.icPath,
    this.isEndTimeline = false,
  });

  Widget get _drawVerticalLine {
    if (isEndTimeline) return Container();
    return CustomPaint(painter: VerticalDottedLine());
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Column(
            children: [
              AnimatedIndicator(
                size: 25,
                state: state ?? StageState.notCompleted,
              ),
              _drawVerticalLine,
            ],
          ),
          const SizedBox(width: 10),
          _getIconWidget,
          Flexible(
            child: Container(
              constraints: const BoxConstraints(minHeight: 55),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    label ?? '',
                    textAlign: TextAlign.left,
                    style: _selectTextStyle(AppFonts.golosTextMedium(14, AppColors.darkGrey)),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _selectColor(Color color) {
    if (state == StageState.notCompleted) return color.withOpacity(0.2);
    return color;
  }

  TextStyle _selectTextStyle(TextStyle style) {
    if (state == StageState.notCompleted) {
      return style.copyWith(color: ApplicationColors.darkGrey.withOpacity(0.2));
    }
    return style;
  }

  Widget get _getIconWidget {
    var color = ApplicationColors.baseBlue01;

    if (icPath == null) return const SizedBox.shrink();
    if (state == StageState.notCompleted) color = ApplicationColors.darkGrey;

    return SvgViewer(
      assetPath: icPath ?? '',
      colorFilter: ColorFilter.mode(_selectColor(color), BlendMode.srcIn),
    );
  }
}
