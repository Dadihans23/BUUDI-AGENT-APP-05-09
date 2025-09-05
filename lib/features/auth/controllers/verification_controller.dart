import 'dart:async';
import 'package:six_cash/features/splash/controllers/splash_controller.dart';
import 'package:six_cash/features/auth/domain/reposotories/auth_repo.dart';
import 'package:get/get.dart';
import 'package:flutter/foundation.dart';

class VerificationController extends GetxController implements GetxService{
  final AuthRepo authRepo;
  VerificationController({required this.authRepo});

  int maxSecond =  0;
  Timer? _timer;
  bool _visibility = false;
  bool get visibility => _visibility;
  Timer? get timer => _timer;

  @override
  void onClose() {
    _cancelTimer();
    super.onClose();
  }

  void _cancelTimer(){
    try {
      if (_timer != null && _timer!.isActive) {
        _timer!.cancel();
        _timer = null;
      }
    } catch (e) {
      debugPrint('Erreur lors de l\'annulation du timer: $e');
    }
  }

  void cancelTimer(){
    _cancelTimer();
  }

  setVisibility(bool value){
    _visibility = value;
    update();
  }
  
  // otp
  String? _otp;
  String? get otp => _otp;
  set setOtp(String pin)=> _otp = pin;

  void startTimer(){
    try {
      _cancelTimer(); // Annule le timer précédent de manière sécurisée
      maxSecond = Get.find<SplashController>().configModel?.otpResendTime ?? 60; // Valeur par défaut
      
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        try {
          if (maxSecond > 0) {
            maxSecond = maxSecond - 1;
            _visibility = false;
          } else {
            _visibility = true;
            _cancelTimer();
          }
          update();
        } catch (e) {
          debugPrint('Erreur dans le timer: $e');
          _cancelTimer();
        }
      });
    } catch (e) {
      debugPrint('Erreur lors du démarrage du timer: $e');
      // Fallback en cas d'erreur
      _visibility = true;
      update();
    }
  }

  void resetTimer() {
    _cancelTimer();
    maxSecond = 0;
    _visibility = true;
    update();
  }
}