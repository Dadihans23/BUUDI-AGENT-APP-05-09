import 'package:six_cash/features/history/screens/transaction_history_screen.dart';
import 'package:six_cash/features/home/domain/enums/navbar_type_enum.dart';
import 'package:six_cash/features/home/screens/home_screen.dart';
import 'package:six_cash/features/notification/screens/notification_screen.dart';
import 'package:six_cash/features/profile/screens/profile_screen.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MenuItemController extends GetxController implements GetxService{

  int _currentIndex = 0;
  bool _isNavigating = false;

  final List<Widget> _screenList = [
    const HomeScreen(),
    const TransactionHistoryScreen(),
    const NotificationScreen(),
    const ProfileScreen(),
  ];

  List<Widget> get getScreenList => _screenList;
  int get getCurrentIndex => _currentIndex;
  bool get isNavigating => _isNavigating;

  @override
  void onInit() {
    super.onInit();
    // Initialisation sécurisée
    _currentIndex = 0;
  }

  @override
  void onClose() {
    // Nettoyage des ressources
    _isNavigating = false;
    super.onClose();
  }

  void updateNavbarScreen(NavbarType navbarType, {bool isUpdate = true}){
    try {
      if (_isNavigating) {
        debugPrint('Navigation déjà en cours, ignorée');
        return;
      }

      _isNavigating = true;
      final newIndex = _getNavbarIndex(navbarType);
      
      if (newIndex != _currentIndex) {
        _currentIndex = newIndex;
        
        if(isUpdate) {
          update();
        }
      }
      
      _isNavigating = false;
    } catch (e) {
      debugPrint('Erreur lors de la mise à jour de la navigation: $e');
      _isNavigating = false;
      // Fallback vers l'écran d'accueil en cas d'erreur
      _currentIndex = 0;
      if (isUpdate) {
        update();
      }
    }
  }

  int _getNavbarIndex(NavbarType navbarType) {
    try {
      switch(navbarType) {
        case NavbarType.homeScreen:
          return 0;
        case NavbarType.transactionHistoryScreen:
          return 1;
        case NavbarType.notificationScreen:
          return 2;
        case NavbarType.profileScreen:
          return 3;
        default:
          return 0; // Fallback vers l'écran d'accueil
      }
    } catch (e) {
      debugPrint('Erreur lors de la détermination de l\'index: $e');
      return 0; // Fallback vers l'écran d'accueil
    }
  }

  void resetToHome() {
    _currentIndex = 0;
    _isNavigating = false;
    update();
  }
}
