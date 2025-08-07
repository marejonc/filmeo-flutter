import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// App typography constants using Google Fonts Montserrat
abstract final class AppTypography {
  // Heading styles
  static TextStyle get h1 => GoogleFonts.montserrat(
    fontSize: 44,
    fontWeight: FontWeight.w500,
    height: 56 / 44,
    letterSpacing: 0,
  );

  static TextStyle get h2 => GoogleFonts.montserrat(
    fontSize: 32,
    fontWeight: FontWeight.w500,
    height: 40 / 32,
    letterSpacing: 0,
  );

  static TextStyle get h3 => GoogleFonts.montserrat(
    fontSize: 22,
    fontWeight: FontWeight.w500,
    height: 32 / 22,
    letterSpacing: 0,
  );

  static TextStyle get h4 => GoogleFonts.montserrat(
    fontSize: 20,
    fontWeight: FontWeight.w500,
    height: 32 / 20,
    letterSpacing: 0,
  );

  static TextStyle get h6 => GoogleFonts.montserrat(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: 32 / 20,
    letterSpacing: 0,
  );

  // Body styles
  static TextStyle get b1 => GoogleFonts.montserrat(
    fontSize: 18,
    fontWeight: FontWeight.w500,
    height: 32 / 18,
    letterSpacing: 0,
  );

  static TextStyle get b2 => GoogleFonts.montserrat(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 32 / 18,
    letterSpacing: 0,
  );

  static TextStyle get b3 => GoogleFonts.montserrat(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 20 / 16,
    letterSpacing: 0,
  );

  static TextStyle get b4 => GoogleFonts.montserrat(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    height: 32 / 16,
    letterSpacing: 0,
  );

  static TextStyle get b5 => GoogleFonts.montserrat(
    fontSize: 14,
    fontWeight: FontWeight.w300,
    height: 24 / 14,
    letterSpacing: 0,
  );

  static TextStyle get b6 => GoogleFonts.montserrat(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 24 / 14,
    letterSpacing: 0,
  );

  static TextStyle get b7 => GoogleFonts.montserrat(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 24 / 14,
    letterSpacing: 0,
  );

  static TextStyle get b8 => GoogleFonts.montserrat(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 24 / 14,
    letterSpacing: 0,
  );

  // Info styles
  static TextStyle get info => GoogleFonts.montserrat(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 16 / 12,
    letterSpacing: 0,
  );

  static TextStyle get info2 => GoogleFonts.montserrat(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 16 / 12,
    letterSpacing: 0,
  );

  static TextStyle get infoRoundedDiagram => GoogleFonts.montserrat(
    fontSize: 12,
    fontWeight: FontWeight.w300,
    height: 16 / 12,
    letterSpacing: 0,
  );

  static TextStyle get smallInfo => GoogleFonts.montserrat(
    fontSize: 10,
    fontWeight: FontWeight.w500,
    height: 16 / 10,
    letterSpacing: 0,
  );

  static TextStyle get smallInfo2 => GoogleFonts.montserrat(
    fontSize: 10,
    fontWeight: FontWeight.w600,
    height: 16 / 10,
    letterSpacing: 0,
  );
}
