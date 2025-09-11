import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:six_cash/data/api/api_checker.dart';
import 'package:six_cash/features/auth/controllers/auth_controller.dart';
import 'package:six_cash/features/splash/controllers/splash_controller.dart';
import 'package:six_cash/helper/custom_snackbar_helper.dart';
import 'package:six_cash/helper/route_helper.dart';
import 'package:six_cash/util/images.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late StreamSubscription<List<ConnectivityResult>> subscription;
  Timer? _timeoutTimer;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _onInitLoad();

    // Timeout de sécurité pour éviter les blocages
    _timeoutTimer = Timer(const Duration(seconds: 30), () {
      if (!_isInitialized) {
        debugPrint('Timeout de sécurité atteint, redirection forcée');
        _forceRoute();
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
    subscription.cancel();
    _timeoutTimer?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(Images.logo_merchant, height: 230),
            SizedBox(height: 20),
            CircularProgressIndicator(),
            SizedBox(height: 20),
            Text(
              'Chargement...',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
          ],
        ),
      ),
    );
  }

  void _onRoute() async {
    try {
      final result = await Get.find<SplashController>().getConfigData().timeout(
        const Duration(seconds: 15),
        onTimeout: () {
          debugPrint(
              'Timeout lors de la récupération des données de configuration');
          return Response(statusCode: 408, statusText: 'Timeout');
        },
      );

      if (result.isOk) {
        _isInitialized = true;
        _timeoutTimer?.cancel();

        Timer(const Duration(seconds: 1), () async {
          try {
            await Get.offNamed(RouteHelper.getLoginRoute(
              countryCode:
                  Get.find<AuthController>().getUserData()?.countryCode,
              phoneNumber: Get.find<AuthController>().getUserData()?.phone,
            ));
          } catch (e) {
            debugPrint('Erreur lors de la navigation: $e');
            _forceRoute();
          }
        });
      } else {
        debugPrint(
            'Erreur lors de la récupération des données: ${result.statusText}');
        _forceRoute();
      }
    } catch (e) {
      debugPrint('Erreur lors de la route: $e');
      _forceRoute();
    }
  }

  void _forceRoute() {
    _isInitialized = true;
    _timeoutTimer?.cancel();

    try {
      Get.offNamed(RouteHelper.getLoginRoute(
        countryCode: Get.find<AuthController>().getUserData()?.countryCode,
        phoneNumber: Get.find<AuthController>().getUserData()?.phone,
      ));
    } catch (e) {
      debugPrint('Erreur lors de la route forcée: $e');
      // Fallback ultime avec valeurs par défaut
      try {
        Get.offAllNamed(RouteHelper.getLoginRoute(
          countryCode: '+225', // Code pays par défaut
          phoneNumber: '', // Numéro vide par défaut
        ));
      } catch (fallbackError) {
        debugPrint('Erreur lors du fallback ultime: $fallbackError');
        // Dernier recours - redirection vers la route de base
        Get.offAllNamed('/');
      }
    }
  }

  void _onInitLoad() {
    try {
      // Initialisation des données partagées
      Get.find<SplashController>().initSharedData();

      // Écoute des changements de connectivité avec timeout
      subscription = Connectivity().onConnectivityChanged.listen(
        (List<ConnectivityResult> result) async {
          try {
            bool isConnected = result.contains(ConnectivityResult.mobile) ||
                result.contains(ConnectivityResult.wifi);

            // Vérification VPN avec timeout
            bool isVpnActive = false;
            try {
              isVpnActive = await ApiChecker.isVpnActive().timeout(
                const Duration(seconds: 5),
                onTimeout: () {
                  debugPrint('Timeout lors de la vérification VPN');
                  return false;
                },
              );
            } catch (e) {
              debugPrint('Erreur lors de la vérification VPN: $e');
              isVpnActive = false;
            }

            if (isVpnActive || result.contains(ConnectivityResult.vpn)) {
              showCustomSnackBarHelper('Vous utilisez un VPN', isVpn: true);
            } else if (isConnected) {
              _onRoute();
            }
          } catch (e) {
            debugPrint('Erreur lors de la vérification de connectivité: $e');
            _forceRoute();
          }
        },
        onError: (error) {
          debugPrint('Erreur de connectivité: $error');
          _forceRoute();
        },
      );

      // Tentative de route immédiate
      _onRoute();
    } catch (e) {
      debugPrint('Erreur lors de l\'initialisation: $e');
      _forceRoute();
    }
  }
}
