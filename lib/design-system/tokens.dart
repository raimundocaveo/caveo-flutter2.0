import 'package:flutter/material.dart';

class Tokens {
  static const colors = BaseColors();

  static const spacing = BaseSpacing();

  static const borderRadius = BaseBorderRadius();

  static const typography = BaseTypography();
}

class BaseColors {
  const BaseColors();

  final brand = const ColorScale(
    s50: Color(0xFFF2F6FC),
    s100: Color(0xFFBFD4F0),
    s200: Color(0xFF91B5E5),
    s300: Color(0xFF6194D9),
    s400: Color(0xFF3073CE),
    s500: Color(0xFF0052C2),
    s600: Color(0xFF00429B),
    s700: Color(0xFF003174),
    s800: Color(0xFF00214E),
    s900: Color(0xFF001027),
  );

  final brandGreen = const ColorScale(
    s50: Color(0xFFF7FDF8),
    s100: Color(0xFFD7F5DD),
    s200: Color(0xFFBBEDC4),
    s300: Color(0xFF9CE6AA),
    s400: Color(0xFF7EDE90),
    s500: Color(0xFF60D676),
    s600: Color(0xFF4DAB5E),
    s700: Color(0xFF3A8047),
    s800: Color(0xFF26562F),
    s900: Color(0xFF132B18),
  );

  final brandWhite = const ColorScale(
    s50: Color(0xFFFFFFFF),
    s100: Color(0xFFFFFFFF),
    s200: Color(0xFFFFFFFF),
    s300: Color(0xFFFFFFFF),
    s400: Color(0xFFFFFFFF),
    s500: Color(0xFFFFFFFF),
    s600: Color(0xFFCCCCCC),
    s700: Color(0xFF999999),
    s800: Color(0xFF666666),
    s900: Color(0xFF333333),
  );

  final digitalBlue = const ColorScale(
    s50: Color(0xFFF2FDFF),
    s100: Color(0xFFBFF4FF),
    s200: Color(0xFF91EDFF),
    s300: Color(0xFF61E4FF),
    s400: Color(0xFF30DCFF),
    s500: Color(0xFF00D4FF),
    s600: Color(0xFF00AACC),
    s700: Color(0xFF007F99),
    s800: Color(0xFF005566),
    s900: Color(0xFF002A33),
  );

  final neutral = const ColorScale(
    s50: Color(0xFFF9FAFB),
    s100: Color(0xFFF3F4F6),
    s200: Color(0xFFE5E7EB),
    s300: Color(0xFFD1D5DB),
    s400: Color(0xFF9CA3AF),
    s500: Color(0xFF6B7280),
    s600: Color(0xFF4B5563),
    s700: Color(0xFF374151),
    s800: Color(0xFF1F2937),
    s900: Color(0xFF111827),
  );

  final neutralLight = const ColorScale(
    s50: Color(0xFFFFFFFF),
    s100: Color(0xFFFFFFFF),
    s200: Color(0xFFFFFFFF),
    s300: Color(0xFFFFFFFF),
    s400: Color(0xFFFFFFFF),
    s500: Color(0xFFFFFFFF),
    s600: Color(0xFFCCCCCC),
    s700: Color(0xFF999999),
    s800: Color(0xFF666666),
    s900: Color(0xFF333333),
  );

  final neutralDark = const ColorScale(
    s50: Color(0xFFF6F6F7),
    s100: Color(0xFFD0D4D9),
    s200: Color(0xFFAEA5BD),
    s300: Color(0xFF8A95A0),
    s400: Color(0xFF667483),
    s500: Color(0xFF425466),
    s600: Color(0xFF354352),
    s700: Color(0xFF28323D),
    s800: Color(0xFF1A2229),
    s900: Color(0xFF0D1114),
  );

  final darkBackground = const ColorScale(
    s50: Color(0xFFF3F4F5),
    s100: Color(0xFFC2C9CF),
    s200: Color(0xFF96A1AD),
    s300: Color(0xFF677889),
    s400: Color(0xFF394E64),
    s500: Color(0xFF0A2540),
    s600: Color(0xFF081E33),
    s700: Color(0xFF061626),
    s800: Color(0xFF040F1A),
    s900: Color(0xFF02070D),
  );

  final lightBackground = const ColorScale(
    s50: Color(0xFFFFFFFF),
    s100: Color(0xFFFDFEFE),
    s200: Color(0xFFFDFDFE),
    s300: Color(0xFFFAFBFD),
    s400: Color(0xFFF9FAFD),
    s500: Color(0xFFF7F9FC),
    s600: Color(0xFFC6C7CA),
    s700: Color(0xFF949597),
    s800: Color(0xFF636465),
    s900: Color(0xFF313232),
  );

  final error = const ColorScale(
    s50: Color(0xFFFEF6F4),
    s100: Color(0xFFfad1c9),
    s200: Color(0xFFf6afa1),
    s300: Color(0xFFf18c78),
    s400: Color(0xFFed6b4e),
    s500: Color(0xFFe94625),
    s600: Color(0xFFba381e),
    s700: Color(0xFF8c2a16),
    s800: Color(0xFF5d1c0f),
    s900: Color(0xFF2f0e07),
  );

  final warning = const ColorScale(
    s50: Color(0xFFFEFBF3),
    s100: Color(0xFFFAECC1),
    s200: Color(0xFFF6DE95),
    s300: Color(0xFFF6DE95),
    s400: Color(0xFFEEC137),
    s500: Color(0xFFEAB308),
    s600: Color(0xFFBB8F06),
    s700: Color(0xFF8C6B05),
    s800: Color(0xFF5E4803),
    s900: Color(0xFF2F2402),
  );

  final success = const ColorScale(
    s50: Color(0xFFF7FDF8),
    s100: Color(0xFFD7F5DD),
    s200: Color(0xFFBBEDC4),
    s300: Color(0xFF9CE6AA),
    s400: Color(0xFF7EDE90),
    s500: Color(0xFF60D676),
    s600: Color(0xFF4DAB5E),
    s700: Color(0xFF3A8047),
    s800: Color(0xFF26562F),
    s900: Color(0xFF132B18),
  );
}

class ColorScale {
  final Color s50;
  final Color s100;
  final Color s200;
  final Color s300;
  final Color s400;
  final Color s500;
  final Color s600;
  final Color s700;
  final Color s800;
  final Color s900;

  const ColorScale({
    required this.s50,
    required this.s100,
    required this.s200,
    required this.s300,
    required this.s400,
    required this.s500,
    required this.s600,
    required this.s700,
    required this.s800,
    required this.s900,
  });
}

class BaseBorderRadius {
  const BaseBorderRadius();

  final r4 = 4.0;
  final r8 = 8.0;
  final r12 = 12.0;
  final r16 = 16.0;
  final r20 = 20.0;
  final r999 = 999.0;
}

class BaseSpacing {
  const BaseSpacing();

  final s4 = 4.0;
  final s8 = 8.0;
  final s12 = 12.0;
  final s16 = 16.0;
  final s20 = 20.0;
  final s24 = 24.0;
  final s28 = 28.0;
  final s32 = 32.0;
  final s36 = 36.0;
  final s40 = 40.0;
  final s44 = 44.0;
  final s48 = 48.0;
  final s52 = 52.0;
  final s56 = 56.0;
  final s60 = 60.0;
  final s64 = 64.0;
  final s68 = 68.0;
  final s72 = 72.0;
  final s76 = 76.0;
  final s80 = 80.0;
}

class BaseTypography {
  const BaseTypography();

  // Display 01
  final display01Regular = const TextStyle(
    fontFamily: 'BasierSquare',
    fontWeight: FontWeight.w400,
    fontSize: 24,
    letterSpacing: 0,
  );

  final display01Medium = const TextStyle(
    fontFamily: 'BasierSquare',
    fontWeight: FontWeight.w500,
    fontSize: 24,
    letterSpacing: 0,
  );

  final display01SemiBold = const TextStyle(
    fontFamily: 'BasierSquare',
    fontWeight: FontWeight.w600,
    fontSize: 24,
    letterSpacing: 0,
  );

  final display01Bold = const TextStyle(
    fontFamily: 'BasierSquare',
    fontWeight: FontWeight.w500,
    fontSize: 24,
    letterSpacing: 0,
  );

  // Heading 01
  final heading01Regular = const TextStyle(
    fontFamily: 'BasierSquare',
    fontWeight: FontWeight.w400,
    fontSize: 20,
    letterSpacing: 0,
  );

  final heading02Regular = const TextStyle(
    fontFamily: 'BasierSquare',
    fontWeight: FontWeight.w400,
    fontSize: 16,
    letterSpacing: 0,
  );

  final heading01Medium = const TextStyle(
    fontFamily: 'BasierSquare',
    fontWeight: FontWeight.w500,
    fontSize: 20,
    letterSpacing: 0,
  );

  final heading02Medium = const TextStyle(
    fontFamily: 'BasierSquare',
    fontWeight: FontWeight.w500,
    fontSize: 16,
    letterSpacing: 0,
  );

  final heading01Bold = const TextStyle(
    fontFamily: 'BasierSquare',
    fontWeight: FontWeight.w600,
    fontSize: 20,
    letterSpacing: 0,
  );

  final heading02Bold = const TextStyle(
    fontFamily: 'BasierSquare',
    fontWeight: FontWeight.w500,
    fontSize: 16,
    letterSpacing: 0,
  );

  // Subheading 01
  final subheading01Regular = const TextStyle(
    fontFamily: 'BasierSquare',
    fontWeight: FontWeight.w400,
    fontSize: 9,
    letterSpacing: 0,
  );

  final subheading01Medium = const TextStyle(
    fontFamily: 'BasierSquare',
    fontWeight: FontWeight.w500,
    fontSize: 9,
    letterSpacing: 0,
  );

  final subheading01Bold = const TextStyle(
    fontFamily: 'BasierSquare',
    fontWeight: FontWeight.w500,
    fontSize: 9,
    letterSpacing: 0,
  );

  // Paragraph 01
  final paragraph01Regular = const TextStyle(
    fontFamily: 'BasierSquare',
    fontWeight: FontWeight.w400,
    fontSize: 14,
    letterSpacing: 0,
  );

  final paragraph01Medium = const TextStyle(
    fontFamily: 'BasierSquare',
    fontWeight: FontWeight.w500,
    fontSize: 14,
    letterSpacing: 0,
  );

  final paragraph01Bold = const TextStyle(
    fontFamily: 'BasierSquare',
    fontWeight: FontWeight.w600,
    fontSize: 14,
    letterSpacing: 0,
  );

  // Paragraph 02
  final paragraph02Regular = const TextStyle(
    fontFamily: 'BasierSquare',
    fontWeight: FontWeight.w400,
    fontSize: 12,
    letterSpacing: 0,
  );

  final paragraph02Medium = const TextStyle(
    fontFamily: 'BasierSquare',
    fontWeight: FontWeight.w500,
    fontSize: 12,
    letterSpacing: 0,
  );

  final paragraph02Bold = const TextStyle(
    fontFamily: 'BasierSquare',
    fontWeight: FontWeight.w500,
    fontSize: 12,
    letterSpacing: 0,
  );

  // Paragraph 03
  final paragraph03Regular = const TextStyle(
    fontFamily: 'BasierSquare',
    fontWeight: FontWeight.w400,
    fontSize: 10,
    letterSpacing: 0,
  );

  final paragraph03Bold = const TextStyle(
    fontFamily: 'BasierSquare',
    fontWeight: FontWeight.w500,
    fontSize: 10,
    letterSpacing: 0,
  );

  // Caption 01
  final caption01Regular = const TextStyle(
    fontFamily: 'BasierSquare',
    fontWeight: FontWeight.w400,
    fontSize: 8,
    letterSpacing: 0,
  );

  final caption01Medium = const TextStyle(
    fontFamily: 'BasierSquare',
    fontWeight: FontWeight.w500,
    fontSize: 8,
    letterSpacing: 0,
  );

  final caption01Bold = const TextStyle(
    fontFamily: 'BasierSquare',
    fontWeight: FontWeight.w500,
    fontSize: 8,
    letterSpacing: 0,
  );
}
