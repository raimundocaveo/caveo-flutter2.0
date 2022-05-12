import 'package:flutter/material.dart';

import '../../shared/utils/app_text_styles.dart';
import '../styles/colors/application_colors.dart';

class ReviewItem extends StatelessWidget {
  final String value;
  final String title;
  final IconData icon;
  final String description;
  const ReviewItem({Key key, this.title, this.value, this.icon, this.description}) : super(key: key);

  Widget get _buildRowIcon {
    if (icon != null) {
      return Icon(
        icon,
        size: 16.0,
        color: ApplicationColors.iconGreyColor,
      );
    }
    return Container();
  }

  Widget get _buildColorReviewItem {
    if (title == 'Cor') {
      return Container(
        width: 80,
        height: 30,
        decoration: BoxDecoration(
          color: Color(int.parse(value)),
          borderRadius: const BorderRadius.all(
            Radius.circular(10),
          ),
        ),
      );
    }
    return Text(value, style: TextStyles.labelOptionDialog);
  }

  Widget get _buildComponentMain {
    if (value != null && value.isNotEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(description, style: TextStyles.labelReviews),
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
      );
    }
    return Container();
  }

  @override
  Widget build(BuildContext context) {
    return _buildComponentMain;
  }
}
