import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';

class ErrorHandler {
  static void initialize() {
    // Capture des erreurs Flutter non gérées
    FlutterError.onError = (FlutterErrorDetails details) {
      debugPrint('Flutter Error: ${details.exception}');
      FirebaseCrashlytics.instance.recordFlutterError(details);
    };

    // Capture des erreurs Dart non gérées
    WidgetsBinding.instance.defaultBinaryMessenger.setMessageHandler('error',
        (error) {
      debugPrint('Platform Error: $error');
      FirebaseCrashlytics.instance.recordError(error, StackTrace.current);
      return null;
    });

    // Gestion des erreurs GetX
    Get.config(
      enableLog: true,
      defaultDurationTransition: const Duration(milliseconds: 300),
    );
  }

  static void handleError(dynamic error, StackTrace? stackTrace,
      {String? context}) {
    debugPrint('Error in $context: $error');

    try {
      FirebaseCrashlytics.instance.recordError(
        error,
        stackTrace,
        reason: context ?? 'Unknown context',
      );
    } catch (e) {
      debugPrint('Failed to record error to Crashlytics: $e');
    }

    // Affichage d'un message d'erreur utilisateur si possible
    if (Get.context != null) {
      Get.snackbar(
        'Erreur',
        'Une erreur inattendue s\'est produite. Veuillez réessayer.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red[100],
        colorText: Colors.red[900],
        duration: const Duration(seconds: 3),
      );
    }
  }

  static Future<T> safeAsync<T>(
    Future<T> Function() operation, {
    String? context,
    T? defaultValue,
  }) async {
    try {
      return await operation();
    } catch (e, stackTrace) {
      handleError(e, stackTrace, context: context);
      if (defaultValue != null) {
        return defaultValue;
      }
      rethrow;
    }
  }

  static T safeSync<T>(
    T Function() operation, {
    String? context,
    T? defaultValue,
  }) {
    try {
      return operation();
    } catch (e, stackTrace) {
      handleError(e, stackTrace, context: context);
      if (defaultValue != null) {
        return defaultValue;
      }
      rethrow;
    }
  }
}
