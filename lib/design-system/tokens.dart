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
    s50: Color(0xFFEFF6FF),
    s100: Color(0xFFDBEAFE),
    s200: Color(0xFFBFDBFE),
    s300: Color(0xFF93C5FD),
    s400: Color(0xFF60A5FA),
    s500: Color(0xFF3B82F6),
    s600: Color(0xFF2563EB),
    s700: Color(0xFF1D4ED8),
    s800: Color(0xFF1E40AF),
    s900: Color(0xFF1E3A8A),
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

  final error = const ColorScale(
    s50: Color(0xFFFEF2F2),
    s100: Color(0xFFFEE2E2),
    s200: Color(0xFFFECACA),
    s300: Color(0xFFFCA5A5),
    s400: Color(0xFFF87171),
    s500: Color(0xFFEF4444),
    s600: Color(0xFFDC2626),
    s700: Color(0xFFB91C1C),
    s800: Color(0xFF991B1B),
    s900: Color(0xFF7F1D1D),
  );

  final warning = const ColorScale(
    s50: Color(0xFFFEFCE8),
    s100: Color(0xFFFEF9C3),
    s200: Color(0xFFFEF08A),
    s300: Color(0xFFFDE047),
    s400: Color(0xFFFACC15),
    s500: Color(0xFFEAB308),
    s600: Color(0xFFCA8A04),
    s700: Color(0xFFA16207),
    s800: Color(0xFF854D0E),
    s900: Color(0xFF713F12),
  );

  final success = const ColorScale(
    s50: Color(0xFFF0FDF4),
    s100: Color(0xFFDCFCE7),
    s200: Color(0xFFBBF7D0),
    s300: Color(0xFF86EFAC),
    s400: Color(0xFF4ADE80),
    s500: Color(0xFF22C55E),
    s600: Color(0xFF16A34A),
    s700: Color(0xFF15803D),
    s800: Color(0xFF166534),
    s900: Color(0xFF14532D),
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
  final r16 = 16.0;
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
    fontFamily: 'Golos Text',
    fontWeight: FontWeight.w400,
    fontSize: 24,
    letterSpacing: 0,
  );

  final display01Medium = const TextStyle(
    fontFamily: 'Golos Text',
    fontWeight: FontWeight.w500,
    fontSize: 24,
    letterSpacing: 0,
  );

  final display01Bold = const TextStyle(
    fontFamily: 'Golos Text',
    fontWeight: FontWeight.w700,
    fontSize: 24,
    letterSpacing: 0,
  );

  // Heading 01
  final heading01Regular = const TextStyle(
    fontFamily: 'Golos Text',
    fontWeight: FontWeight.w400,
    fontSize: 20,
    letterSpacing: 0,
  );

  final heading02Regular = const TextStyle(
    fontFamily: 'Golos Text',
    fontWeight: FontWeight.w400,
    fontSize: 16,
    letterSpacing: 0,
  );

  final heading01Medium = const TextStyle(
    fontFamily: 'Golos Text',
    fontWeight: FontWeight.w500,
    fontSize: 20,
    letterSpacing: 0,
  );

  final heading02Medium = const TextStyle(
    fontFamily: 'Golos Text',
    fontWeight: FontWeight.w500,
    fontSize: 16,
    letterSpacing: 0,
  );

  final heading01Bold = const TextStyle(
    fontFamily: 'Golos Text',
    fontWeight: FontWeight.w700,
    fontSize: 20,
    letterSpacing: 0,
  );

  final heading02Bold = const TextStyle(
    fontFamily: 'Golos Text',
    fontWeight: FontWeight.w700,
    fontSize: 16,
    letterSpacing: 0,
  );

  // Subheading 01
  final subheading01Regular = const TextStyle(
    fontFamily: 'Golos Text',
    fontWeight: FontWeight.w400,
    fontSize: 9,
    letterSpacing: 0,
  );

  final subheading01Medium = const TextStyle(
    fontFamily: 'Golos Text',
    fontWeight: FontWeight.w500,
    fontSize: 9,
    letterSpacing: 0,
  );

  final subheading01Bold = const TextStyle(
    fontFamily: 'Golos Text',
    fontWeight: FontWeight.w700,
    fontSize: 9,
    letterSpacing: 0,
  );

  // Paragraph 01
  final paragraph01Regular = const TextStyle(
    fontFamily: 'Golos Text',
    fontWeight: FontWeight.w400,
    fontSize: 14,
    letterSpacing: 0,
  );

  final paragraph01Medium = const TextStyle(
    fontFamily: 'Golos Text',
    fontWeight: FontWeight.w500,
    fontSize: 14,
    letterSpacing: 0,
  );

  final paragraph01Bold = const TextStyle(
    fontFamily: 'Golos Text',
    fontWeight: FontWeight.w700,
    fontSize: 14,
    letterSpacing: 0,
  );

  // Paragraph 02
  final paragraph02Regular = const TextStyle(
    fontFamily: 'Golos Text',
    fontWeight: FontWeight.w400,
    fontSize: 12,
    letterSpacing: 0,
  );

  final paragraph02Medium = const TextStyle(
    fontFamily: 'Golos Text',
    fontWeight: FontWeight.w500,
    fontSize: 12,
    letterSpacing: 0,
  );

  final paragraph02Bold = const TextStyle(
    fontFamily: 'Golos Text',
    fontWeight: FontWeight.w700,
    fontSize: 12,
    letterSpacing: 0,
  );

  // Paragraph 03
  final paragraph03Regular = const TextStyle(
    fontFamily: 'Golos Text',
    fontWeight: FontWeight.w400,
    fontSize: 10,
    letterSpacing: 0,
  );

  final paragraph03Bold = const TextStyle(
    fontFamily: 'Golos Text',
    fontWeight: FontWeight.w700,
    fontSize: 10,
    letterSpacing: 0,
  );

  // Caption 01
  final caption01Regular = const TextStyle(
    fontFamily: 'Golos Text',
    fontWeight: FontWeight.w400,
    fontSize: 8,
    letterSpacing: 0,
  );

  final caption01Medium = const TextStyle(
    fontFamily: 'Golos Text',
    fontWeight: FontWeight.w500,
    fontSize: 8,
    letterSpacing: 0,
  );

  final caption01Bold = const TextStyle(
    fontFamily: 'Golos Text',
    fontWeight: FontWeight.w700,
    fontSize: 8,
    letterSpacing: 0,
  );
}
