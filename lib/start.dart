import 'dart:async';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:mp_driverplus_app/core/error/error_entity.dart';
import 'package:mp_driverplus_app/core/localizations/localizations.dart';
import 'package:mp_driverplus_app/injection_container.dart';
import 'package:mp_driverplus_app/presentation/ui/app/app.dart';
import 'package:mp_driverplus_app/presentation/ui/app/app_view_model.dart';
import 'core/logger/logger.dart';
import 'core/services/checker_service/app_check_internet_service.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // await Firebase.initializeApp();
  // LocalNotificationManager.showNotification(message.data, message);
}

Future<void> start() async {
  runZonedGuarded(
        () async {
      WidgetsFlutterBinding.ensureInitialized();
      // await Firebase.initializeApp();

      // FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
      // PlatformDispatcher.instance.onError = (error, stack) {
      //   FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
      //   return true;
      // };

      await initHiveForFlutter();
      await configureDependencies();
      // await Firebase.initializeApp();
      AppCheckInternetService.instance.init();
      // FirebaseMessaging.onBackgroundMessage.call(_firebaseMessagingBackgroundHandler);
      await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitDown, DeviceOrientation.portraitUp]).then((
          _,
          ) {
        Bloc.observer = SimpleBlocObserver();
        runApp(
          EasyLocalization(
            supportedLocales: supportedLanguage,
            path: 'assets/localizations',
            fallbackLocale: defaultLanguage,
            startLocale: defaultLanguage,
            child: BlocProvider(create: (context) => getIt<AppViewModel>(), child: const App()),
          ),
        );
      });
    },
        (error, stackTrace) {
      if (error is ErrorEntity && error is! NullPointerErrorEntity) {
        loggerNoStack.e('${error.runtimeType}: ${error.message}');
      } else {
        logger.e('$error $stackTrace');
      }
    },
  );
}

class SimpleBlocObserver extends BlocObserver {
  @override
  void onEvent(Bloc<dynamic, dynamic> bloc, Object? event) {
    super.onEvent(bloc, event);
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    super.onError(bloc, error, stackTrace);
  }

  @override
  void onTransition(Bloc<dynamic, dynamic> bloc, Transition<dynamic, dynamic> transition) {
    super.onTransition(bloc, transition);
  }

  @override
  void onCreate(bloc) {
    loggerNoStack.i('Bloc ${bloc.runtimeType} Created');
    super.onCreate(bloc);
  }

  @override
  void onChange(bloc, change) {
    // loggerNoStack.i(
    //   'Bloc ${bloc.runtimeType} State Changed:\nCurrent State: ${change.currentState}\nNext State:    ${change.nextState}',
    // );

    super.onChange(bloc, change);
  }

  @override
  void onClose(bloc) {
    loggerNoStack.i('Bloc ${bloc.runtimeType} Closed');
    super.onClose(bloc);
  }
}