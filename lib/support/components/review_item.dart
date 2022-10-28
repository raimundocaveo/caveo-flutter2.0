import 'package:flutter/material.dart';

import '../styles/application_colors.dart';
import '../styles/application_typography.dart';

class ReviewItem extends StatelessWidget {
  final String? value;
  final String? title;
  final bool? editMode;
  final IconData? icon;
  final Function()? onPressed;

  const ReviewItem({
    super.key,
    this.title,
    this.value,
    this.icon,
    this.onPressed,
    this.editMode = false,
  });

  Widget get _buildRowIcon {
    if (icon != null) {
      return Icon(icon, size: 16.0, color: ApplicationColors.iconGreyColor);
    }
    return Container();
  }

  Widget get _buildColorReviewItem {
    if (title == 'Cor') {
      return Container(
        width: 80,
        height: 30,
        decoration: BoxDecoration(
          color: Color(int.parse(value!)),
          borderRadius: const BorderRadius.all(
            Radius.circular(10),
          ),
        ),
      );
    }
    return Text(value!, style: _getTextStyles);
  }

  TextStyle get _getTextStyles {
    if (editMode!) {
      return ApplicationTypography.labelPricePlantao;
    }
    return ApplicationTypography.labelPricePlantao.copyWith(color: ApplicationColors.iconGreyColor);
  }

  @override
  Widget build(BuildContext context) {
    if (value != null && value!.isNotEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: InkWell(
          onTap: _onPressed,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(title ?? '', style: ApplicationTypography.labelReviews),
              ),
              Row(
                children: [
                  _buildRowIcon,
                  Flexible(
                    child: _buildColorReviewItem,
                  ),
                ],
              ),
              const Divider(),
            ],
          ),
        ),
      );
    }
    return Container();
  }

  Function()? get _onPressed {
    if (editMode!) {
      return onPressed;
    }
    return null;
  }
}
