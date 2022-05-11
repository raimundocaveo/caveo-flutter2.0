import 'package:flutter/material.dart';

import '../../shared/components/taxes_counter_widget.dart';
import '../../shared/utils/app_text_styles.dart';
import '../styles/colors/application_colors.dart';

class GradientTextButton extends StatelessWidget {
  final IconData icon;
  final bool rateCount;
  final String description;
  final Function() onPressed;

  const GradientTextButton({
    Key key,
    this.icon,
    this.rateCount,
    this.description,
    @required this.onPressed,
  }) : super(key: key);

  Widget get _rateCount {
    if (rateCount == false) {
      return const TaxesCounterWidget();
    }
    return Container();
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: TextButton(
        style: TextButton.styleFrom(
          padding: const EdgeInsets.all(0.0),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        ),
        onPressed: onPressed,
        child: Ink(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              stops: [0.5, 1.0],
              end: Alignment.topRight,
              begin: Alignment.bottomLeft,
              colors: [
                ApplicationColors.greenMainButton01,
                ApplicationColors.greenMainButton02,
              ],
            ),
            borderRadius: BorderRadius.all(Radius.circular(8.0)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Icon(
                        icon,
                        size: 48.0,
                        color: ApplicationColors.backgroundColor,
                      ),
                    ),
                  ),
                  _rateCount,
                ],
              ),
              Align(
                alignment: Alignment.bottomLeft,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
                  child: Text(description, style: TextStyles.subtitleLight),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}