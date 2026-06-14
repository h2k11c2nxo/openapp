import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyle {
  static const defaultTextColor = AppColors.textPrimary;

  static const textHeightBehaviour = TextHeightBehavior(
    applyHeightToFirstAscent: false,
    applyHeightToLastDescent: false,
    leadingDistribution: TextLeadingDistribution.even,
  );

  // Font size
  static double displayFontSize28 = 28;
  static double displayFontSize24 = 24;
  static double textFontSize20 = 20;
  static double textFontSize18 = 18;
  static double textFontSize16 = 16;
  static double textFontSize14 = 14;
  static double textFontSize13 = 13;
  static double textFontSize12 = 12;
  static double textFontSize10 = 10;
  static double textFontSize8 = 8;
  static double textFontSize6 = 6;

  // Font height
  static const double textFontHeight2Xl = 32 / 24; // 2Xl
  static const double textFontHeightXl = 28 / 20; // Xl
  static const double textFontHeight2Lg = 26 / 18; // 2Lg
  static const double textFontHeightLg = 24 / 16; // Lg
  static const double textFontHeight2Md = 20 / 14; // 2Md
  static const double textFontHeightMd = 18 / 13; // Md
  static const double textFontHeight2Sm = 18 / 12; // 2Sm
  static const double textFontHeightSm = 14 / 10; // Sm
  static const double textFontHeight2Xs = 12 / 8; // 2Xs
  static const double textFontHeightXs = 10 / 6; // Xs

  // Font weight
  static const FontWeight fontWeightCaption = FontWeight.w400;
  static const FontWeight fontWeightMedium = FontWeight.w500;
  static const FontWeight fontWeightSemiBold = FontWeight.w600;
  static const FontWeight fontWeightBold = FontWeight.w700;

  // Text style

  /// Heading
  static TextStyle textHeadingH0 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: displayFontSize28,
      fontWeight: fontWeightBold,
      height: textFontHeight2Xl,
    ),
  );

  static TextStyle textHeadingH1 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: displayFontSize24,
      fontWeight: fontWeightBold,
      height: textFontHeight2Xl,
    ),
  );
  static TextStyle textHeadingH2 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: textFontSize20,
      fontWeight: fontWeightBold,
      height: textFontHeightXl,
    ),
  );
  static TextStyle textHeadingH3 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: textFontSize18,
      fontWeight: fontWeightBold,
      height: textFontHeight2Lg,
    ),
  );
  static TextStyle textHeadingH4 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: textFontSize16,
      fontWeight: fontWeightBold,
      height: textFontHeightLg,
    ),
  );
  static TextStyle textHeadingH5 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: textFontSize14,
      fontWeight: fontWeightBold,
      height: textFontHeight2Md,
    ),
  );
  static TextStyle textHeadingH6 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: textFontSize13,
      fontWeight: fontWeightBold,
      height: textFontHeightMd,
    ),
  );
  static TextStyle textHeadingH7 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: textFontSize12,
      fontWeight: fontWeightBold,
      height: textFontHeight2Sm,
    ),
  );
  static TextStyle textHeadingH8 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: textFontSize10,
      fontWeight: fontWeightBold,
      height: textFontHeightSm,
    ),
  );
  static TextStyle textHeadingH9 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: textFontSize8,
      fontWeight: fontWeightBold,
      height: textFontHeight2Xs,
    ),
  );
  static TextStyle textHeadingH10 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: textFontSize6,
      fontWeight: fontWeightBold,
      height: textFontHeightXs,
    ),
  );

  /// Subtitle
  static TextStyle textSubtitleS1 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: displayFontSize24,
      fontWeight: fontWeightSemiBold,
      height: textFontHeight2Xl,
    ),
  );
  static TextStyle textSubtitleS2 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: textFontSize20,
      fontWeight: fontWeightSemiBold,
      height: textFontHeightXl,
    ),
  );
  static TextStyle textSubtitleS3 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: textFontSize18,
      fontWeight: fontWeightSemiBold,
      height: textFontHeight2Lg,
    ),
  );
  static TextStyle textSubtitleS4 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: textFontSize16,
      fontWeight: fontWeightSemiBold,
      height: textFontHeightLg,
    ),
  );
  static TextStyle textSubtitleS5 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: textFontSize14,
      fontWeight: fontWeightSemiBold,
      height: textFontHeight2Md,
    ),
  );
  static TextStyle textSubtitleS6 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: textFontSize13,
      fontWeight: fontWeightSemiBold,
      height: textFontHeightMd,
    ),
  );
  static TextStyle textSubtitleS7 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: textFontSize12,
      fontWeight: fontWeightSemiBold,
      height: textFontHeight2Sm,
    ),
  );
  static TextStyle textSubtitleS8 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: textFontSize10,
      fontWeight: fontWeightSemiBold,
      height: textFontHeightSm,
    ),
  );
  static TextStyle textSubtitleS9 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: textFontSize8,
      fontWeight: fontWeightSemiBold,
      height: textFontHeight2Xs,
    ),
  );
  static TextStyle textSubtitleS10 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: textFontSize6,
      fontWeight: fontWeightSemiBold,
      height: textFontHeightXs,
    ),
  );

  /// Body
  static TextStyle textBodyB1 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: displayFontSize24,
      fontWeight: fontWeightMedium,
      height: textFontHeight2Xl,
    ),
  );
  static TextStyle textBodyB2 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: textFontSize20,
      fontWeight: fontWeightMedium,
      height: textFontHeightXl,
    ),
  );
  static TextStyle textBodyB3 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: textFontSize18,
      fontWeight: fontWeightMedium,
      height: textFontHeight2Lg,
    ),
  );
  static TextStyle textBodyB4 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: textFontSize16,
      fontWeight: fontWeightMedium,
      height: textFontHeightLg,
    ),
  );
  static TextStyle textBodyB5 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: textFontSize14,
      fontWeight: fontWeightMedium,
      height: textFontHeight2Md,
    ),
  );
  static TextStyle textBodyB6 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: textFontSize13,
      fontWeight: fontWeightMedium,
      height: textFontHeightMd,
    ),
  );
  static TextStyle textBodyB7 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: textFontSize12,
      fontWeight: fontWeightMedium,
      height: textFontHeight2Sm,
    ),
  );
  static TextStyle textBodyB8 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: textFontSize10,
      fontWeight: fontWeightMedium,
      height: textFontHeightSm,
    ),
  );
  static TextStyle textBodyB9 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: textFontSize8,
      fontWeight: fontWeightMedium,
      height: textFontHeight2Xs,
    ),
  );
  static TextStyle textBodyB10 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: textFontSize6,
      fontWeight: fontWeightMedium,
      height: textFontHeightXs,
    ),
  );

  /// Caption
  static TextStyle textCaptionC1 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: displayFontSize24,
      fontWeight: fontWeightCaption,
      height: textFontHeight2Xl,
    ),
  );
  static TextStyle textCaptionC2 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: textFontSize20,
      fontWeight: fontWeightCaption,
      height: textFontHeightXl,
    ),
  );
  static TextStyle textCaptionC3 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: textFontSize18,
      fontWeight: fontWeightCaption,
      height: textFontHeight2Lg,
    ),
  );
  static TextStyle textCaptionC4 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: textFontSize16,
      fontWeight: fontWeightCaption,
      height: textFontHeightLg,
    ),
  );
  static TextStyle textCaptionC5 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: textFontSize14,
      fontWeight: fontWeightCaption,
      height: textFontHeight2Md,
    ),
  );
  static TextStyle textCaptionC6 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: textFontSize13,
      fontWeight: fontWeightCaption,
      height: textFontHeightMd,
    ),
  );
  static TextStyle textCaptionC7 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: textFontSize12,
      fontWeight: fontWeightCaption,
      height: textFontHeight2Sm,
    ),
  );
  static TextStyle textCaptionC8 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: textFontSize10,
      fontWeight: fontWeightCaption,
      height: textFontHeightSm,
    ),
  );
  static TextStyle textCaptionC9 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: textFontSize8,
      fontWeight: fontWeightCaption,
      height: textFontHeight2Xs,
    ),
  );
  static TextStyle textCaptionC10 = GoogleFonts.inter(
    textStyle: TextStyle(
      color: defaultTextColor,
      fontSize: textFontSize6,
      fontWeight: fontWeightCaption,
      height: textFontHeightXs,
    ),
  );
}
