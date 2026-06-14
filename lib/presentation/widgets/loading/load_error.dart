import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';

class LoadError extends StatelessWidget {
  final String text;
  final TextStyle? textStyle;
  final String? logo;
  final double logoWidth;
  final double logoHeight;
  final RefreshCallback onRefresh;

  const LoadError({
    super.key,
    this.text = 'An error occurred!',
    this.textStyle,
    this.logo,
    this.logoWidth = 100,
    this.logoHeight = 100,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView.builder(
        itemBuilder: (context, index) {
          return Container(
            height: 140,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            margin: const EdgeInsets.only(top: 80),
            child: Column(
              children: [
                if (logo != null) ...[Image.asset(logo!, width: logoWidth, height: logoHeight), const Gap(16)],
                Expanded(child: Text(text, style: textStyle ?? AppTextStyle.textBodyB1)),
              ],
            ),
          );
        },
        itemCount: 1,
      ),
    );
  }
}
