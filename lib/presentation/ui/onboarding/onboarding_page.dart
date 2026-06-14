import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mp_driverplus_app/config/navigation/app_navigation.gr.dart';
import 'package:mp_driverplus_app/generated/assets.gen.dart';
import 'package:mp_driverplus_app/generated/locale_keys.gen.dart';
import 'package:mp_driverplus_app/injection_container.dart';
import 'package:mp_driverplus_app/presentation/ui/onboarding/onboarding_helper.dart';
import 'package:mp_driverplus_app/presentation/ui/onboarding/model/onboarding_data.dart';
import 'package:mp_driverplus_app/presentation/ui/onboarding/widget/onboarding_item.dart';
import 'package:mp_driverplus_app/presentation/widgets/button/app_button.dart';
import 'package:mp_driverplus_app/presentation/widgets/images/app_image.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

@RoutePage()
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _controller = PageController();
  late final ValueNotifier<double> pageNotifier;
  late final ValueNotifier<int> currentIndexNotifier;
  late final OnboardingHelper helper;

  @override
  void initState() {
    super.initState();
    helper = getIt<OnboardingHelper>();
    pageNotifier = ValueNotifier(0);
    currentIndexNotifier = ValueNotifier(0);

    _controller.addListener(() {
      pageNotifier.value = _controller.page ?? 0;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    pageNotifier.dispose();
    currentIndexNotifier.dispose();
    super.dispose();
  }

  final List<OnboardingData> pages = [
    OnboardingData(
      title: LocaleKeys.onboarding_step1_title.tr(),
      description: LocaleKeys.onboarding_step1_description.tr(),
      illustration: Assets.icons.icOnboarding1,
      background: Assets.background.step1,
      buttonText: LocaleKeys.onboarding_step1_button.tr(),
    ),
    OnboardingData(
      title: LocaleKeys.onboarding_step2_title.tr(),
      description: LocaleKeys.onboarding_step2_description.tr(),
      illustration: Assets.icons.icOnboarding2,
      background: Assets.background.step2,
      buttonText: LocaleKeys.onboarding_step2_button.tr(),
    ),
    OnboardingData(
      title: LocaleKeys.onboarding_step3_title.tr(),
      description: LocaleKeys.onboarding_step3_description.tr(),
      illustration: Assets.icons.icOnboarding3,
      background: Assets.background.step3,
      buttonText: LocaleKeys.onboarding_step3_button.tr(),
    ),
    OnboardingData(
      title: LocaleKeys.onboarding_step4_title.tr(),
      description: LocaleKeys.onboarding_step4_description.tr(),
      illustration: Assets.icons.icOnboarding4,
      background: Assets.background.step4,
      buttonText: LocaleKeys.onboarding_step4_button.tr(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          ValueListenableBuilder<double>(
            valueListenable: pageNotifier,
            builder: (context, page, _) {
              return Stack(
                children: List.generate(pages.length, (index) {
                  final distance = (page - index).abs().clamp(0.0, 1.0);

                  return Opacity(
                    opacity: 1 - distance,
                    child: Transform.translate(
                      offset: Offset((page - index) * 40, 0),
                      child: AppImage(
                        pages[index].background,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                      ),
                    ),
                  );
                }),
              );
            },
          ),

          SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: PageView.builder(
                    controller: _controller,
                    itemCount: pages.length,
                    onPageChanged: (index) {
                      currentIndexNotifier.value = index;
                    },
                    itemBuilder: (context, index) {
                      return ValueListenableBuilder<double>(
                        valueListenable: pageNotifier,
                        builder: (context, page, _) {
                          final distance = (page - index).abs().clamp(0.0, 1.0);

                          return OnboardingItem(data: pages[index], animationValue: 1 - distance, index: index);
                        },
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: ValueListenableBuilder<int>(
                    valueListenable: currentIndexNotifier,
                    builder: (context, index, _) {
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            width: double.infinity,
                            child: AppButton.text(
                              title: pages[index].buttonText,
                              appButtonSize: AppButtonSize.medium(),
                              appButtonColor: AppButtonColor.primary(),
                              onPress: () {
                                final index = currentIndexNotifier.value;
                                if (index < pages.length - 1) {
                                  _controller.nextPage(
                                    duration: const Duration(milliseconds: 300),
                                    curve: Curves.easeOut,
                                  );
                                } else {
                                  helper.onboarding();
                                  context.router.replaceAll([const LoginRoute()]);
                                }
                              },
                            ),
                          ),
                          const SizedBox(height: 20),
                          SmoothPageIndicator(
                            controller: _controller,
                            count: pages.length,
                            effect: const WormEffect(dotHeight: 8, dotWidth: 8, activeDotColor: Color(0xFF4C6EF5)),
                          ),
                        ],
                      );
                    },
                  ),
                ),
                const Gap(60),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
