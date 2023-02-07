import 'package:flutter/material.dart';

import 'application_colors.dart';

// TODO : Identação e uso de applicationcolor
class ApplicationTypography {
  static const TextStyle titleWelcome = TextStyle(
    fontFamily: 'Poppins',
    fontWeight: FontWeight.w400,
    color: Color(0xffF8F9FC),
    fontSize: 20,
  );

  static const titleName = TextStyle(
    fontFamily: 'Poppins',
    fontWeight: FontWeight.w600,
    color: Color(0xffF8F9FC),
    fontSize: 20,
  );

  static const TextStyle titleLogin = TextStyle(
    fontFamily: 'Poppins',
    fontWeight: FontWeight.w600,
    color: Color(0xff39404A),
    fontSize: 18,
  );

  static const TextStyle titleCrm = TextStyle(
    fontSize: 13,
    fontFamily: 'Poppins',
    color: Color(0xff7CA0DC),
    fontWeight: FontWeight.w400,
    decoration: TextDecoration.none,
  );

  static const TextStyle subtitleHero = TextStyle(
    fontSize: 13,
    fontFamily: 'Poppins',
    color: Color(0xffE9EEF6),
    fontWeight: FontWeight.w400,
    decoration: TextDecoration.none,
  );

  static const TextStyle subtitleLight = TextStyle(
    fontFamily: 'Poppins',
    fontWeight: FontWeight.w500,
    color: Colors.white,
    fontSize: 13,
  );

  static const TextStyle labelSnackBar = TextStyle(
    fontFamily: 'Segoe',
    fontWeight: FontWeight.w400,
    color: Colors.white,
    fontSize: 14,
  );

  static const TextStyle subtitleLightDisable = TextStyle(
    fontFamily: 'Poppins',
    fontWeight: FontWeight.w500,
    color: Color(0x65f8f9fc),
    fontSize: 13,
  );

  static const TextStyle appbarText = TextStyle(
    fontFamily: 'Poppins',
    fontWeight: FontWeight.w500,
    color: Colors.white,
    fontSize: 18,
  );

  static const TextStyle poppinsWhite15 = TextStyle(
    fontFamily: 'Poppins',
    fontWeight: FontWeight.w500,
    color: Colors.white,
    fontSize: 15,
  );

  static const TextStyle appbarTextDark = TextStyle(
    fontFamily: 'Poppins',
    fontWeight: FontWeight.w500,
    color: Color(0xff676C76),
    fontSize: 17,
  );

  static const TextStyle labelReviews = TextStyle(
    fontFamily: 'Poppins',
    fontWeight: FontWeight.w500,
    color: Color(0xff93979E),
    fontSize: 14,
  );

  static const TextStyle numberDash = TextStyle(
    fontFamily: 'Poppins',
    fontWeight: FontWeight.w500,
    color: Color(0xff39404A),
    fontSize: 24,
  );

  static const TextStyle label = TextStyle(
    fontFamily: 'Segoe',
    fontWeight: FontWeight.w400,
    color: Color(0xff77869E),
    fontSize: 13,
  );

  static const TextStyle labelReviewResult = TextStyle(
    fontFamily: 'Segoe',
    fontWeight: FontWeight.w500,
    color: Color(0xff676C76),
    fontSize: 14,
  );

  static const TextStyle defaultDaysCalendar = TextStyle(
    fontFamily: 'Poppins',
    fontWeight: FontWeight.w500,
    color: Color(0xff000000),
    fontSize: 14,
  );

  static const TextStyle disableDaysCalendar = TextStyle(
    fontFamily: 'Poppins',
    fontWeight: FontWeight.w500,
    color: Color(0xff77869E),
    fontSize: 13,
  );

  static const TextStyle labelTextinput = TextStyle(
    fontFamily: 'Segoe',
    fontWeight: FontWeight.w400,
    color: Color(0xff676C76),
    fontSize: 18,
  );

  static const TextStyle labelOptionDialog = TextStyle(
    fontFamily: 'Segoe',
    fontWeight: FontWeight.w400,
    color: Color(0xff39404A),
    fontSize: 16,
  );

  static const TextStyle labelDestaque = TextStyle(
    fontFamily: 'Segoe',
    fontWeight: FontWeight.w600,
    color: Color(0xff003897),
    fontSize: 16,
  );

  static const TextStyle labelDestaqueValor = TextStyle(
    fontFamily: 'Segoe',
    fontWeight: FontWeight.w600,
    color: Color(0xff0090FF),
    fontSize: 17,
  );

  static const TextStyle errorStyle = TextStyle(
    fontFamily: 'Segoe',
    fontWeight: FontWeight.w500,
    color: Color(0xffef2a2a),
    fontSize: 14,
  );

  static const TextStyle labelTerms = TextStyle(
    fontFamily: 'Segoe',
    fontWeight: FontWeight.w400,
    color: Color(0xff39404A),
    fontSize: 15,
  );

  static const TextStyle poppinsSemiBoldDark14 = TextStyle(
    fontFamily: 'Poppins',
    fontWeight: FontWeight.w500,
    color: Color(0xff39404A),
    fontSize: 14,
  );

  static const TextStyle subtitle2 = TextStyle(
    fontFamily: 'Segoe',
    fontWeight: FontWeight.w400,
    color: Color(0xff676C76),
    fontSize: 15,
  );

  static const TextStyle subtitle3 = TextStyle(
    fontFamily: 'Segoe',
    fontWeight: FontWeight.w400,
    color: Color(0xff7CA0DC),
    fontSize: 12,
  );

  static const TextStyle label6sp = TextStyle(
    fontFamily: 'Segoe',
    fontWeight: FontWeight.w400,
    color: Color(0xff77869E),
    fontSize: 16,
  );

  static const TextStyle labelBottomBar = TextStyle(
    fontFamily: 'Segoe',
    fontWeight: FontWeight.w400,
    color: Color(0xff78839C),
    fontSize: 13,
  );

  static const TextStyle labelBottomBarDisable = TextStyle(
    fontFamily: 'Segoe',
    fontWeight: FontWeight.w400,
    color: Color(0x8078839c),
    fontSize: 13,
  );

  static const TextStyle mesIcon = TextStyle(
    fontFamily: 'Segoe',
    fontWeight: FontWeight.w600,
    color: Color(0xff0090FF),
    fontSize: 14,
  );

  static const TextStyle cardButtonLabelText = TextStyle(
    fontFamily: 'Segoe',
    fontWeight: FontWeight.w600,
    color: Color(0xff676C76),
    fontSize: 16,
  );

  static const TextStyle labelButtonText = TextStyle(
    fontFamily: 'Segoe',
    fontWeight: FontWeight.w600,
    color: Colors.white,
    fontSize: 16,
  );

  static const TextStyle labelStatusPlantao = TextStyle(
    fontFamily: 'Segoe',
    fontWeight: FontWeight.w600,
    color: Colors.white,
    fontSize: 10,
  );

  static TextStyle segoeSemiBoldWhite(double fontSize) {
    return TextStyle(
      fontSize: fontSize,
      fontFamily: 'Segoe',
      color: Colors.white,
      fontWeight: FontWeight.w500,
    );
  }

  static TextStyle segoeSemiBoldGray(double fontSize) {
    return TextStyle(
      fontSize: fontSize,
      fontFamily: 'Segoe',
      fontWeight: FontWeight.w600,
      color: ApplicationColors.grey,
    );
  }

  static TextStyle segoeSemiBoldDarkGray(double fontSize) {
    return TextStyle(
      fontSize: fontSize,
      fontFamily: 'Segoe',
      fontWeight: FontWeight.w600,
      color: ApplicationColors.darkGrey,
    );
  }

  static TextStyle segoeSemiBoldLightRed(double fontSize) {
    return TextStyle(
      fontSize: fontSize,
      fontFamily: 'Segoe',
      fontWeight: FontWeight.w600,
      color: ApplicationColors.lightRed,
    );
  }

  static TextStyle segoeSemiBold(double fontSize, Color color) {
    return TextStyle(
      color: color,
      fontSize: fontSize,
      fontFamily: 'Segoe',
      fontWeight: FontWeight.w600,
    );
  }

  static TextStyle segoeRegularLightGray01(double fontSize) {
    return TextStyle(
      fontSize: fontSize,
      fontFamily: 'Segoe',
      fontWeight: FontWeight.w400,
      color: ApplicationColors.lightGrey01,
    );
  }

  static TextStyle segoeRegularWhite(double fontSize) {
    return TextStyle(
      fontSize: fontSize,
      fontFamily: 'Segoe',
      color: Colors.white,
      fontWeight: FontWeight.w400,
    );
  }

  static TextStyle poppinsSemiBoldDarkGray(double fontSize) {
    return TextStyle(
      fontSize: fontSize,
      fontFamily: 'Poppins',
      fontWeight: FontWeight.w600,
      color: ApplicationColors.darkGrey,
    );
  }

  static TextStyle poppinsRegularDarkGray(double fontSize) {
    return TextStyle(
      fontSize: fontSize,
      fontFamily: 'Poppins',
      fontWeight: FontWeight.w400,
      color: ApplicationColors.darkGrey,
    );
  }

  static TextStyle poppinsRegularGrey(double fontSize) {
    return TextStyle(
      fontSize: fontSize,
      fontFamily: 'Poppins',
      fontWeight: FontWeight.w400,
      color: ApplicationColors.grey,
    );
  }

  static TextStyle poppinsRegularRed(double fontSize) {
    return TextStyle(
      fontSize: fontSize,
      fontFamily: 'Poppins',
      fontWeight: FontWeight.w400,
      color: ApplicationColors.lightRed,
    );
  }

  static TextStyle poppinsMediumDarkGray(double fontSize) {
    return TextStyle(
      fontSize: fontSize,
      fontFamily: 'Poppins',
      fontWeight: FontWeight.w500,
      color: ApplicationColors.darkGrey,
    );
  }

  static TextStyle poppinsMediumWhite(double fontSize) {
    return TextStyle(
      fontSize: fontSize,
      fontFamily: 'Poppins',
      fontWeight: FontWeight.w500,
      color: ApplicationColors.white,
    );
  }

  static TextStyle poppinsMediumLightGray02(double fontSize) {
    return TextStyle(
      fontSize: fontSize,
      fontFamily: 'Poppins',
      fontWeight: FontWeight.w500,
      color: ApplicationColors.lightGrey02,
    );
  }

  static TextStyle poppinsMediumWaterGray03(double fontSize) {
    return TextStyle(
      fontSize: fontSize,
      fontFamily: 'Poppins',
      fontWeight: FontWeight.w500,
      color: ApplicationColors.waterGrey03,
    );
  }

  static const TextStyle labelPricePlantao = TextStyle(
    fontFamily: 'Segoe',
    fontWeight: FontWeight.w600,
    color: Color(0xff39404A),
    fontSize: 16,
  );

  static const TextStyle cardButtonSubtitleText = TextStyle(
    fontFamily: 'Segoe',
    fontWeight: FontWeight.w400,
    color: Color(0xff77869E),
    fontSize: 13,
  );

  static const TextStyle labelBody = TextStyle(
    fontFamily: 'Segoe',
    fontWeight: FontWeight.w400,
    color: Color(0xff676C76),
    fontSize: 14,
  );

  static const TextStyle labelProfilePage = TextStyle(
    fontFamily: 'Segoe',
    fontWeight: FontWeight.w400,
    color: Color(0xffE9EEF6),
    fontSize: 14,
  );

  static const TextStyle labelLightButton = TextStyle(
    fontFamily: 'Segoe',
    fontWeight: FontWeight.w600,
    color: Color(0xffffffff),
    fontSize: 14,
  );

  static TextStyle segoeSemiBoldBlue(double fontSize) {
    return TextStyle(
      fontSize: fontSize,
      fontFamily: 'Segoe',
      fontWeight: FontWeight.w600,
      color: ApplicationColors.baseBlue01,
    );
  }

  static TextStyle poppinsRegular(double fontSize, Color color) {
    return TextStyle(
      color: color,
      fontSize: fontSize,
      fontFamily: 'Poppins',
      fontWeight: FontWeight.w400,
    );
  }

  static TextStyle poppinsSemiBold(double fontSize, Color color) {
    return TextStyle(
      color: color,
      fontSize: fontSize,
      fontFamily: 'Poppins',
      fontWeight: FontWeight.w600,
    );
  }

  static TextStyle poppinsMedium(double fontSize, Color color) {
    return TextStyle(
      color: color,
      fontSize: fontSize,
      fontFamily: 'Poppins',
      fontWeight: FontWeight.w500,
    );
  }

  static TextStyle segoeBold(double fontSize, Color color) {
    return TextStyle(
      color: color,
      fontSize: fontSize,
      fontFamily: 'Segoe',
      fontWeight: FontWeight.w700,
    );
  }

  static TextStyle segoeRegular(double fontSize, Color color) {
    return TextStyle(
      color: color,
      fontSize: fontSize,
      fontFamily: 'Segoe',
      fontWeight: FontWeight.w400,
    );
  }

  static TextStyle segoeRegularShadow(double fontSize, Color color) {
    return TextStyle(
      color: color,
      fontSize: fontSize,
      fontFamily: 'Segoe',
      fontWeight: FontWeight.w400,
      shadows: const <Shadow>[
        Shadow(
          offset: Offset(2, 2),
          color: ApplicationColors.black66,
          blurRadius: 25.0,
        ),
      ],
    );
  }
}
