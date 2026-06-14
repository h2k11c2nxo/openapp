import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:lottie/lottie.dart';
import 'package:mp_driverplus_app/config/flavors/flavors.dart';
import 'package:mp_driverplus_app/config/navigation/app_navigation.dart';
import 'package:mp_driverplus_app/config/navigation/app_navigation.gr.dart';
import 'package:mp_driverplus_app/core/enums/auth_status.dart';
import 'package:mp_driverplus_app/core/events/global_event.dart';
import 'package:mp_driverplus_app/core/utils/keyboard_utils.dart';
import 'package:mp_driverplus_app/generated/assets.gen.dart';
import 'package:mp_driverplus_app/injection_container.dart';
import 'package:mp_driverplus_app/presentation/common/pages/base_page.dart';
import 'package:mp_driverplus_app/presentation/common/message/app_message.dart';
import 'package:mp_driverplus_app/presentation/common/message/core_message_mapper.dart';
import 'package:mp_driverplus_app/presentation/common/utils/toast_message_utils.dart';
import 'package:mp_driverplus_app/presentation/ui/app/app_view_model.dart';
import 'package:mp_driverplus_app/presentation/ui/app/app_state.dart';
import 'package:mp_driverplus_app/presentation/ui/auth/register/confirm_register/confirm_register_page.dart';
import 'package:mp_driverplus_app/presentation/widgets/debug/graphql_debug_floating_button.dart';
import 'package:mp_driverplus_app/presentation/widgets/debug/graphql_debug_overlay.dart';
import 'package:overlay_support/overlay_support.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:toastification/toastification.dart';

class App extends BasePage<AppViewModel, AppState> {
  const App({super.key});

  @override
  BasePageState createState() => _AppState();
}

class _AppState extends BasePageState<App, AppViewModel, AppState> with WidgetsBindingObserver {
  late final StreamSubscription _messageSub;
  late final StreamSubscription _logoutSub;

  AppLifecycleState _lifecycleState = AppLifecycleState.resumed;
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);

    _messageSub = getIt<GlobalEvent>().messageStream.listen((event) {
      if (_lifecycleState == AppLifecycleState.resumed && mounted) {
        final message = CoreMessageMapper.toApp(event);
        ToastMessageUtils.showOnMessageGlobal(
          message.messageType,
          message.title,
          message.content,
          isSingleLine: message.isSingleLine,
          useBgColor: message.useBgColor,
          icon: message.iconWidget,
        );
      }
    });

    _logoutSub = getIt<GlobalEvent>().logoutStream.listen((event) {
      if (event) {
        viewModel.logout();
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.setLocale(const Locale('vi'));
    });
    viewModel.openApp();
  }

  @override
  Widget builder(BuildContext context, AppViewModel viewModel, AppState state) {
    return OverlaySupport.global(
      child: RefreshConfiguration(
        springDescription: const SpringDescription(mass: 1, stiffness: 364.73, damping: 35.2),
        headerBuilder: () => const MaterialClassicHeader(backgroundColor: Colors.blueAccent, color: Colors.white),
        footerBuilder: () => ClassicFooter(
          loadingText: 'Loading',
          idleText: "Load more",
          failedText: 'Load failed',
          canLoadingText: "Ready for load",
          idleIcon: Lottie.asset(Assets.animations.car, width: 50, height: 50),
        ),
        child: BlocListener<AppViewModel, AppState>(
          listenWhen: (previous, current) => previous.authStatus != current.authStatus,
          listener: (_, state) {
            if (state.authStatus == AuthStatus.onboarding) {
              appNavigation.replaceAll([const OnboardingRoute()]);
            } else if (state.authStatus == AuthStatus.authenticated) {
              appNavigation.replaceAll([const MainRoute()]);
            } else if (state.authStatus == AuthStatus.unauthenticated) {
              appNavigation.replaceAll([const LoginRoute()]);
            }
          },
          child: ToastificationWrapper(
            child: GestureDetector(
              onTap: () {
                _hideKeyboard(context);
              },
              child: MaterialApp.router(
                routerConfig: appNavigation.config(),
                localizationsDelegates: [
                  ...context.localizationDelegates,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                supportedLocales: context.supportedLocales,
                locale: context.locale,
                title: F.title,
                themeMode: ThemeMode.light,
                theme: ThemeData(colorScheme: ColorScheme.fromSwatch(backgroundColor: Colors.white60)),
                debugShowCheckedModeBanner: false,
                builder: (context, child) {
                  return MediaQuery(
                    data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(1)),
                    child: GestureDetector(
                      onTap: () {
                        KeyboardUtils.hideKeyboard();
                      },
                      child: Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          child!,
                          GraphQLDebugFloatingButton(
                            onToggle: () {
                              showPopUpDebug(context);
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _hideKeyboard(BuildContext context) {
    FocusScopeNode currentFocus = FocusScope.of(context);
    if (!currentFocus.hasPrimaryFocus && currentFocus.focusedChild != null) {
      FocusManager.instance.primaryFocus?.unfocus();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _lifecycleState = state;
    switch (state) {
      case AppLifecycleState.paused:
        WidgetsBinding.instance.focusManager.primaryFocus?.unfocus();
        break;
      case AppLifecycleState.inactive:
        break;
      case AppLifecycleState.resumed:
        break;
      case AppLifecycleState.detached:
        break;
      case AppLifecycleState.hidden:
        break;
    }
    super.didChangeAppLifecycleState(state);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _messageSub.cancel();
    _logoutSub.cancel();
    super.dispose();
  }
}
