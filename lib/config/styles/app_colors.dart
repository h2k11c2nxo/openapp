import 'package:flutter/material.dart';

class AppColors {
  const AppColors._();

  /// Button
  static const Color buttonBackgroundPrimary = PrimaryColor.s600;
  static const Color buttonBackgroundSecondary = NeutralColor.s50;
  static const Color buttonBackgroundTertiary = PrimaryColor.s50;
  static const Color buttonBackgroundGhostWhite = BaseColor.white;

  static const Color buttonBackgroundDangerPrimary = RedColor.s700;
  static const Color buttonBackgroundDangerSecondary = NeutralColor.s50;
  static const Color buttonBackgroundDangerTertiary = RedColor.s50;
  static const Color buttonBackgroundDangerGhostWhite = BaseColor.white;

  /// Text
  static const Color textWhite = BaseColor.white;
  static const Color textDP = GrayColor.s950;
  static const Color textPrimary = NeutralColor.s900;
  static const Color textSecondary = NeutralColor.s700;
  static const Color textTertiary = NeutralColor.s500;
  static const Color textQuaternary = NeutralColor.s300;
  static const Color textDisabled = NeutralColor.s200;
  static const Color textActivePrimary = PrimaryColor.s600;
  static const Color textOpen = NeutralColor.s900;
  static const Color textOpenWeak = NeutralColor.s50;
  static const Color textNew = PurpleColor.s600;
  static const Color textNewWeak = PurpleColor.s50;
  static const Color textProcessing = BlueColor.s600;
  static const Color textProcessingWeak = BlueColor.s50;
  static const Color textError = RedColor.s600;
  static const Color textErrorWeak = RedColor.s50;
  static const Color textWarning = OrangeColor.s600;
  static const Color textWarningWeak = OrangeColor.s50;
  static const Color textSuccess = GreenColor.s600;
  static const Color textSuccessWeak = GreenColor.s50;

  /// Border
  static const Color borderDP = GrayColor.s200;
  static const Color borderPrimary = NeutralColor.s100;
  static const Color borderSecondary = NeutralColor.s50;
  static const Color borderActive = PrimaryColor.s600;
  static const Color borderError = RedColor.s600;

  /// Background
  static const Color bgBase = BaseColor.white;
  static const Color bgPrimary = NeutralColor.s100;
  static const Color bgSecondary = NeutralColor.s50;
  static const Color bgActive = PrimaryColor.s600;
  static const Color bgWeek = PrimaryColor.s50;
  static const Color bgOpen = NeutralColor.s50;
  static const Color bgOpenStrong = NeutralColor.s600;
  static const Color bgNew = PurpleColor.s50;
  static const Color bgNewStrong = PurpleColor.s600;
  static const Color bgSuccess = GreenColor.s50;
  static const Color bgSuccessStrong = GreenColor.s600;
  static const Color bgProcessing = BlueColor.s50;
  static const Color bgProcessingStrong = BlueColor.s600;
  static const Color bgWarning = OrangeColor.s50;
  static const Color bgWarningStrong = OrangeColor.s600;
  static const Color bgError = RedColor.s50;
  static const Color bgErrorStrong = RedColor.s600;
  static const Color bgNeutralLight = NeutralColor.s25;
  static const Color bgCloudGray = NeutralColor.s400;
  static const Color bgTransparent = Colors.transparent;

  ///  Foreground
  static const Color fgPrimary = NeutralColor.s950;
  static const Color fgSecondary = NeutralColor.s700;
  static const Color fgDP = GrayColor.s200;

  /// Loading
  static const Color loadingPrimary = NeutralColor.s700;
  static const Color loadingBase = NeutralColor.s200;
}

class BaseColor {
  const BaseColor._();

  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color transparent = Colors.transparent;
  static const Color background = Color(0xfff7fbff);
  static const Color pastelBlue = Color(0xff7797ff);
  static const Color kLightGreyBackground = Color(0xfff6f6f6);
  static const Color divider = Color(0xffF5F5F5);
  static const Color title = Color(0xff9F9F9F);
}

class PrimaryColor {
  const PrimaryColor._();

  static const Color s50 = Color(0xffECF0FF);
  static const Color s100 = Color(0xffD8E1FF);
  static const Color s200 = Color(0xffB1C3FF);
  static const Color s300 = Color(0xff94ADFF);
  static const Color s400 = Color(0xff7787FF);
  static const Color s500 = Color(0xff5A80FF);
  static const Color s600 = Color(0xff3D6AFF);
  static const Color s700 = Color(0xff1B3FF5);
  static const Color s800 = Color(0xff142CE1);
  static const Color s900 = Color(0xff1725B6);
  static const Color s950 = Color(0xff19268F);
}

class NeutralColor {
  const NeutralColor._();

  static const Color s25 = Color(0xfff9fafb);
  static const Color s50 = Color(0xfff3f3f4);
  static const Color s75 = Color(0xFFE7E7E7);
  static const Color s100 = Color(0xffe8e8ea);
  static const Color s200 = Color(0xffcfd1d4);
  static const Color s300 = Color(0xffb8babf);
  static const Color s400 = Color(0xffa0a3a9);
  static const Color s500 = Color(0xff888c94);
  static const Color s600 = Color(0xff70757e);
  static const Color s700 = Color(0xff595e69);
  static const Color s800 = Color(0xff414753);
  static const Color s900 = Color(0xff273243);
  static const Color s950 = Color(0xff111928);
}

class GreenColor {
  const GreenColor._();

  static const Color s50 = Color(0xfff0fdf1);
  static const Color s100 = Color(0xffdcfce0);
  static const Color s200 = Color(0xffbaf8c3);
  static const Color s300 = Color(0xff85f095);
  static const Color s400 = Color(0xff48e05f);
  static const Color s500 = Color(0xff20c739);
  static const Color s600 = Color(0xff15aa2c);
  static const Color s700 = Color(0xff148126);
  static const Color s800 = Color(0xff156623);
  static const Color s900 = Color(0xff13541f);
  static const Color s950 = Color(0xff052e0d);
}

class RedColor {
  const RedColor._();

  static const Color s50 = Color(0xfffff0f0);
  static const Color s100 = Color(0xffffe3e4);
  static const Color s200 = Color(0xffffcace);
  static const Color s300 = Color(0xffff9fa7);
  static const Color s400 = Color(0xffff6a79);
  static const Color s500 = Color(0xfffd364e);
  static const Color s600 = Color(0xffed1f42);
  static const Color s700 = Color(0xffc7092e);
  static const Color s800 = Color(0xffa60b2e);
  static const Color s900 = Color(0xff8e0d2f);
  static const Color s950 = Color(0xff500113);
}

class BlueColor {
  const BlueColor._();

  static const Color s50 = Color(0xffeff3ff);
  static const Color s100 = Color(0xffdce5fd);
  static const Color s200 = Color(0xffc0d1fd);
  static const Color s300 = Color(0xff95b5fb);
  static const Color s400 = Color(0xff638df7);
  static const Color s500 = Color(0xff315bf1);
  static const Color s600 = Color(0xff2946e7);
  static const Color s700 = Color(0xff2133d4);
  static const Color s800 = Color(0xff212cac);
  static const Color s900 = Color(0xff202a88);
  static const Color s950 = Color(0xff181d53);
}

class OrangeColor {
  const OrangeColor._();

  static const Color s50 = Color(0xfffff8ec);
  static const Color s100 = Color(0xfffff0d3);
  static const Color s200 = Color(0xffffdea5);
  static const Color s300 = Color(0xffffc56d);
  static const Color s400 = Color(0xffffa132);
  static const Color s500 = Color(0xffff840a);
  static const Color s600 = Color(0xffff6b00);
  static const Color s700 = Color(0xffcc4d02);
  static const Color s800 = Color(0xffa13c0b);
  static const Color s900 = Color(0xff82330c);
  static const Color s950 = Color(0xff461704);
}

class PurpleColor {
  const PurpleColor._();

  static const Color s50 = Color(0xfff5f3ff);
  static const Color s100 = Color(0xffede8ff);
  static const Color s200 = Color(0xffdcd5ff);
  static const Color s300 = Color(0xffc3b3ff);
  static const Color s400 = Color(0xffa587fe);
  static const Color s500 = Color(0xff8957fb);
  static const Color s600 = Color(0xff8646f4);
  static const Color s700 = Color(0xff6c22df);
  static const Color s800 = Color(0xff5a1cbb);
  static const Color s900 = Color(0xff4b1999);
  static const Color s950 = Color(0xff2d0d68);
}

class GradientColor {
  const GradientColor._();

  static const Color s50 = Color(0xffECF0FF);
  static const Color s100 = Color(0xffD8E1FF);
  static const Color s200 = Color(0xffB1C3FF);
  static const Color s300 = Color(0xff94ADFF);
  static const Color s400 = Color(0xff7787FF);
  static const Color s500 = Color(0xff5A80FF);
  static const Color s600 = Color(0xff3D6AFF);
  static const Color s700 = Color(0xff1B3FF5);
  static const Color s800 = Color(0xff142CE1);
  static const Color s900 = Color(0xff1725B6);
  static const Color s950 = Color(0xff19268F);
}

class YellowColor {
  const YellowColor._();

  static const Color s50 = Color(0xffffffe7);
  static const Color s100 = Color(0xfffeffc1);
  static const Color s200 = Color(0xfffffd86);
  static const Color s300 = Color(0xfffff441);
  static const Color s400 = Color(0xffffe50d);
  static const Color s500 = Color(0xffe9c400);
  static const Color s600 = Color(0xffd19e00);
  static const Color s700 = Color(0xffa67102);
  static const Color s800 = Color(0xff89580a);
  static const Color s900 = Color(0xff74480f);
  static const Color s950 = Color(0xff442504);
}

class GrayColor {
  const GrayColor._();

  static const Color s25 = Color(0xfff9f9f9);
  static const Color s50 = Color(0xfff6f6f6);
  static const Color s100 = Color(0xffe7e7e7);
  static const Color s200 = Color(0xffd1d1d1);
  static const Color s300 = Color(0xffb0b0b0);
  static const Color s400 = Color(0xff888888);
  static const Color s500 = Color(0xff6d6d6d);
  static const Color s600 = Color(0xff5d5d5d);
  static const Color s700 = Color(0xff4f4f4f);
  static const Color s800 = Color(0xff454545);
  static const Color s900 = Color(0xff3d3d3d);
  static const Color s950 = Color(0xff262626);
}