import 'dart:async';
import 'dart:ui';
import 'package:camera/camera.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:six_cash/features/language/controllers/localization_controller.dart';
import 'package:six_cash/features/profile/controllers/theme_controller.dart';
import 'package:six_cash/helper/notification_helper.dart';
import 'package:six_cash/helper/route_helper.dart';
import 'package:six_cash/helper/error_handler.dart';
import 'package:six_cash/theme/dark_theme.dart';
import 'package:six_cash/theme/light_theme.dart';
import 'package:six_cash/util/app_constants.dart';
import 'package:six_cash/util/messages.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'helper/get_di.dart' as di;
import 'package:shared_preferences/shared_preferences.dart';

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();
late List<CameraDescription> cameras;

Future<int> incrementUsageCount() async {
  try {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    int currentUsageCount = prefs.getInt('usageCount') ?? 0;
    currentUsageCount++;
    await prefs.setInt('usageCount', currentUsageCount);
    return currentUsageCount;
  } catch (e) {
    debugPrint('Erreur lors de l\'incrémentation du compteur: $e');
    return 0;
  }
}

class TrialPeriodEndedView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Text(
            'Période d\'essai terminée. Merci d\'avoir essayé l\'application.',
            style: TextStyle(fontSize: 20),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}

Future<void> main() async {
  try {
    WidgetsFlutterBinding.ensureInitialized();

    // Configuration de Firebase Crashlytics
    await Firebase.initializeApp();
    FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterError;

    // Initialisation du gestionnaire d'erreurs global
    ErrorHandler.initialize();

    if (GetPlatform.isAndroid) {
      await FirebaseMessaging.instance.requestPermission();
    }

    // Initialisation sécurisée des caméras avec fallback
    try {
      cameras = await availableCameras();
    } catch (e) {
      debugPrint('Erreur lors de l\'initialisation des caméras: $e');
      cameras = [];
      FirebaseCrashlytics.instance.recordError(e, StackTrace.current);
    }

    // Initialisation des dépendances avec gestion d'erreur
    Map<String, Map<String, String>> languages;
    try {
      languages = await di.init();
    } catch (e) {
      debugPrint('Erreur lors de l\'initialisation des dépendances: $e');
      FirebaseCrashlytics.instance.recordError(e, StackTrace.current);
      languages = {};
    }

    // Gestion du compteur d'essais avec gestion d'erreur
    int usageCount = 0;
    try {
      usageCount = await incrementUsageCount();
      print('Vous êtes à votre : $usageCount essai.');
    } catch (e) {
      debugPrint('Erreur lors de la vérification du compteur: $e');
      usageCount = 0;
    }

    if (usageCount > 1000000) {
      print('Période d\'essai terminée');
      runApp(TrialPeriodEndedView());
      return;
    } else {
      print("woooooooooooooooo");
    }

    int? orderID;
    try {
      if (GetPlatform.isMobile) {
        final NotificationAppLaunchDetails? notificationAppLaunchDetails =
            await flutterLocalNotificationsPlugin
                .getNotificationAppLaunchDetails();
        if (notificationAppLaunchDetails?.didNotificationLaunchApp ?? false) {
          orderID = notificationAppLaunchDetails!
                      .notificationResponse!.payload !=
                  null
              ? int.parse(
                  notificationAppLaunchDetails.notificationResponse!.payload!)
              : null;
        }
        await NotificationHelper.initialize(flutterLocalNotificationsPlugin);
        FirebaseMessaging.onBackgroundMessage(myBackgroundMessageHandler);
      }
    } catch (e) {
      debugPrint('Erreur lors de l\'initialisation des notifications: $e');
      FirebaseCrashlytics.instance.recordError(e, StackTrace.current);
    }

    runApp(MyApp(languages: languages, orderID: orderID));
  } catch (e, stackTrace) {
    debugPrint('Erreur critique lors du démarrage: $e');
    FirebaseCrashlytics.instance.recordError(e, stackTrace);

    // Fallback en cas d'erreur critique
    runApp(MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 64, color: Colors.red),
              SizedBox(height: 16),
              Text(
                'Erreur lors du démarrage',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                'Veuillez redémarrer l\'application',
                style: TextStyle(fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    ));
  }
}

class MyApp extends StatelessWidget {
  final Map<String, Map<String, String>>? languages;
  final int? orderID;
  const MyApp({Key? key, required this.languages, required this.orderID})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ThemeController>(
      builder: (themeController) {
        return GetBuilder<LocalizationController>(
          builder: (localizeController) {
            return MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: const TextScaler.linear(1)),
              child: GetMaterialApp(
                navigatorObservers: [FlutterSmartDialog.observer],
                builder: FlutterSmartDialog.init(),
                title: AppConstants.appName,
                debugShowCheckedModeBanner: false,
                navigatorKey: Get.key,
                theme: themeController.darkTheme ? dark : light,
                locale: localizeController.locale,
                translations: Messages(languages: languages),
                fallbackLocale: Locale(AppConstants.languages[0].languageCode!,
                    AppConstants.languages[0].countryCode),
                initialRoute: RouteHelper.getSplashRoute(),
                getPages: RouteHelper.routes,
                defaultTransition: Transition.topLevel,
                transitionDuration: const Duration(milliseconds: 500),
              ),
            );
          },
        );
      },
    );
  }
}
