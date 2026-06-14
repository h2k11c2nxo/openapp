import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:mp_driverplus_app/config/styles/app_colors.dart';
import 'package:mp_driverplus_app/core/mvvm/base_view_model.dart';
import 'package:mp_driverplus_app/core/mvvm/base_state.dart';
import 'package:mp_driverplus_app/core/error/error_entity.dart';
import 'package:mp_driverplus_app/core/events/global_event.dart';
import 'package:mp_driverplus_app/core/extensions/object_extensions.dart';
import 'package:mp_driverplus_app/core/extensions/widget_extensions.dart';
import 'package:mp_driverplus_app/core/models/core_message.dart';
import 'package:mp_driverplus_app/core/utils/keyboard_utils.dart';
import 'package:mp_driverplus_app/generated/assets.gen.dart';
import 'package:mp_driverplus_app/injection_container.dart';
import 'package:mp_driverplus_app/presentation/widgets/animation/app_lottie.dart';
import 'package:mp_driverplus_app/presentation/widgets/animations/animate_logo/animate_logo.dart';
import 'package:mp_driverplus_app/presentation/widgets/loading/loading_indicator.dart';

class LoadingClose extends Notification {}

abstract class BasePage<C extends BaseViewModel<S>, S extends BaseState> extends StatefulWidget
    implements AutoRouteWrapper {
  const BasePage({super.key});

  Widget builder(BuildContext context, C viewModel, S state) {
    return const SizedBox();
  }

  void onInitState(BuildContext context) {}

  void onDispose(BuildContext context) {}

  C buildViewModel(BuildContext context) {
    return getIt<C>();
  }

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider<C>(create: (_) => buildViewModel(context), child: this);
  }

  @override
  State<BasePage> createState() => BasePageState<BasePage<C, S>, C, S>();
}

class BasePageState<W extends BasePage<C, S>, C extends BaseViewModel<S>, S extends BaseState> extends State<W> {
  late C viewModel;
  dynamic data;

  @override
  @mustCallSuper
  void initState() {
    super.initState();
    viewModel = context.read<C>();
    widget.onInitState(context);
    viewModel.initData();
  }

  void onViewLoaded(BuildContext context, C viewModel, S state) {}

  @override
  @mustCallSuper
  void dispose() {
    widget.onDispose(context);
    _GlobalLoadingOverlay().hide(); // giảm counter
    super.dispose();
  }

  void handleError(BuildContext context, Object? error, [StackTrace? stackTrace]) {
    final message = error?.as<ErrorEntity>()?.message ?? 'Có lỗi xảy ra';
    final title = error?.as<ErrorEntity>()?.title ?? 'Thông báo lỗi';
    final isShow = error?.as<ErrorEntity>()?.isShow ?? true;
    if (isShow) {
      getIt<GlobalEvent>().onMessageReceived(CoreMessage.error(message, title: title));
    }
  }

  Widget builder(BuildContext context, C viewModel, S state) {
    return widget.builder(context, viewModel, state);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => KeyboardUtils.hideKeyboard(),
      child: MultiBlocListener(
        listeners: [
          /// Khi loading page hoàn thành → gọi onViewLoaded
          BlocListener<C, S>(
            listenWhen: (preState, state) {
              return preState.pageStatus == PageStatus.loading && state.pageStatus == PageStatus.loaded;
            },
            listener: (context, state) {
              onViewLoaded(context, context.read<C>(), context.read<C>().state);
            },
          ),

          /// Bắt lỗi
          BlocListener<C, S>(
            listenWhen: (preState, state) {
              return preState.errorEntity != state.errorEntity && state.pageStatus == PageStatus.loaded;
            },
            listener: (context, state) {
              if (state.errorEntity != null) {
                handleError(context, state.errorEntity);
              }
            },
          ),

          /// SHOW/HIDE loading overlay
          BlocListener<C, S>(
            listenWhen: (pre, cur) => pre.processing != cur.processing,
            listener: (context, state) {
              if (state.processing) {
                _GlobalLoadingOverlay().show(context);
              } else {
                _GlobalLoadingOverlay().hide();
              }
            },
          ),
        ],
        child: BlocSelector<C, S, PageStatus>(
          selector: (state) => state.pageStatus,
          builder: (context, pageStatus) {
            final hasMaterialApp = context.findAncestorWidgetOfExactType<MaterialApp>() != null;

            return switch (pageStatus) {
              PageStatus.initial => hasMaterialApp ? const _InitialPage() : const _SafeInitialPage(),
              PageStatus.loading => hasMaterialApp ? const _LoadingPage() : const _SafeLoadingPage(),
              PageStatus.loaded => BlocBuilder<C, S>(
                builder: (context, state) =>
                    Directionality(textDirection: TextDirection.ltr, child: builder(context, viewModel, state)),
              ),
              PageStatus.error => BlocSelector<C, S, ErrorEntity?>(
                selector: (state) => state.errorEntity,
                builder: (context, errorEntity) {
                  if (hasMaterialApp) {
                    return _ErrorPage(
                      message: errorEntity?.message ?? 'Đã xảy ra lỗi không mong muốn',
                      retry: () => context.read<C>().retry(),
                    );
                  } else {
                    return _SafeErrorPage(
                      message: errorEntity?.message ?? 'Đã xảy ra lỗi không mong muốn',
                      retry: () => context.read<C>().retry(),
                    );
                  }
                },
              ),
            };
          },
        ),
      ),
    );
  }
}

class _InitialPage extends StatelessWidget {
  const _InitialPage();

  @override
  Widget build(BuildContext context) {
    return const Scaffold();
  }
}

class _LoadingPage extends StatelessWidget {
  const _LoadingPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: AppLottie(asset: Assets.animations.carLoadingInit, width: 180, height: 180)),
    );
  }
}

class _ErrorPage extends StatelessWidget {
  const _ErrorPage({required this.message, required this.retry});

  final String message;
  final VoidCallback retry;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(message),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: retry, child: const Text('Thử lại')),
          ],
        ).paddingAll(16),
      ),
    );
  }
}

class _SafeInitialPage extends StatelessWidget {
  const _SafeInitialPage();

  @override
  Widget build(BuildContext context) {
    return const Directionality(textDirection: TextDirection.ltr, child: Scaffold());
  }
}

class _SafeLoadingPage extends StatelessWidget {
  const _SafeLoadingPage();

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        body: Center(child: AppLottie(asset: Assets.animations.carLoadingInit, width: 180, height: 180)),
      ),
    );
  }
}

class _SafeErrorPage extends StatelessWidget {
  const _SafeErrorPage({required this.message, required this.retry});

  final String message;
  final VoidCallback retry;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(message),
              const SizedBox(height: 12),
              ElevatedButton(onPressed: retry, child: const Text('Thử lại')),
            ],
          ).paddingAll(16),
        ),
      ),
    );
  }
}

class _GlobalLoadingOverlay {
  static final _GlobalLoadingOverlay _instance = _GlobalLoadingOverlay._internal();
  factory _GlobalLoadingOverlay() => _instance;
  _GlobalLoadingOverlay._internal();

  OverlayEntry? _overlayEntry;
  int _loadingCount = 0;

  void show(BuildContext context) {
    _loadingCount++;

    if (_overlayEntry != null) return;

    _overlayEntry = OverlayEntry(
      builder: (_) => Stack(
        children: [
          ModalBarrier(dismissible: false, color: Colors.grey.withValues(alpha: 0.5)),
          const Center(child: AnimatedLogo()),
        ],
      ),
    );

    Overlay.of(context, rootOverlay: true).insert(_overlayEntry!);
  }

  void hide() {
    if (_loadingCount > 0) {
      _loadingCount--;
    }

    // Nếu vẫn còn màn hình đang loading thì không hide
    if (_loadingCount > 0) return;

    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  void reset() {
    _loadingCount = 0;
    hide();
  }
}
