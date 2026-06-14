import 'package:auto_route/annotations.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cached_pdfview/flutter_cached_pdfview.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/core/extensions/string_extensions.dart';
import 'package:mp_driverplus_app/core/extensions/widget_extensions.dart';
import 'package:mp_driverplus_app/presentation/widgets/app_bar/app_bar_custom.dart';

import '../../../config/styles/app_text_styles.dart';
import '../../../core/logger/logger.dart';

@RoutePage()
class PDFViewPage extends StatelessWidget {
  final String path;
  final String? title;
  final Widget? bottom;

  const PDFViewPage({super.key, required this.path, this.title, this.bottom});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarCustom(title: title, backgroundColor: BaseColor.white),
      bottomNavigationBar: bottom,
      backgroundColor: AppColors.bgSecondary,
      body: path.isPdf
          ? const PDF(pageFling: false, pageSnap: false, fitPolicy: FitPolicy.BOTH, backgroundColor: BaseColor.white)
                .cachedFromUrl(
                  path,
                  maxAgeCacheObject: const Duration(days: 5),
                  maxNrOfCacheObjects: 3,
                  placeholder: (progress) {
                    return Center(
                      child: CircularProgressIndicator(
                        backgroundColor: AppColors.bgPrimary,
                        valueColor: AlwaysStoppedAnimation<Color>(AppColors.textProcessing),
                        value: progress,
                      ),
                    );
                  },
                  errorWidget: (e) {
                    logger.e('PDF Viewer error', error: e);
                    return const _ErrorView();
                  },
                )
                .paddingAll(12)
          : const Center(child: CircularProgressIndicator(color: AppColors.bgPrimary)),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView();

  @override
  Widget build(BuildContext context) {
    return Center(child: Text('LocaleKeys.error_expired_pdf_message.tr()', style: AppTextStyle.textBodyB4));
  }
}
