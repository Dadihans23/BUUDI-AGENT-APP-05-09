import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ResourceManager {
  static final ResourceManager _instance = ResourceManager._internal();
  factory ResourceManager() => _instance;
  ResourceManager._internal();

  final Map<String, Timer> _timers = {};
  final Map<String, bool> _isLoading = {};
  final Map<String, DateTime> _lastApiCall = {};

  // Gestion des timers
  void registerTimer(String key, Timer timer) {
    _timers[key] = timer;
  }

  void cancelTimer(String key) {
    try {
      final timer = _timers[key];
      if (timer != null && timer.isActive) {
        timer.cancel();
        _timers.remove(key);
      }
    } catch (e) {
      debugPrint('Erreur lors de l\'annulation du timer $key: $e');
    }
  }

  void cancelAllTimers() {
    for (final key in _timers.keys.toList()) {
      cancelTimer(key);
    }
  }

  // Gestion des états de chargement
  void setLoading(String key, bool isLoading) {
    _isLoading[key] = isLoading;
  }

  bool isLoading(String key) {
    return _isLoading[key] ?? false;
  }

  // Protection contre les appels API multiples
  bool canMakeApiCall(String key, {Duration cooldown = const Duration(seconds: 2)}) {
    final lastCall = _lastApiCall[key];
    if (lastCall == null) {
      _lastApiCall[key] = DateTime.now();
      return true;
    }

    final timeSinceLastCall = DateTime.now().difference(lastCall);
    if (timeSinceLastCall >= cooldown) {
      _lastApiCall[key] = DateTime.now();
      return true;
    }

    return false;
  }

  // Nettoyage des ressources
  void cleanup() {
    cancelAllTimers();
    _isLoading.clear();
    _lastApiCall.clear();
  }

  // Vérification de l'état du widget
  static bool isWidgetMounted(State state) {
    return state.mounted;
  }

  // Gestion sécurisée de setState
  static void safeSetState(State state, VoidCallback fn) {
    if (isWidgetMounted(state)) {
      state.setState(fn);
    }
  }

  // Debouncing des appels
  static Timer debounce(VoidCallback callback, Duration duration) {
    return Timer(duration, callback);
  }

  // Throttling des appels
  static Timer throttle(VoidCallback callback, Duration duration) {
    return Timer(duration, callback);
  }
}

// Mixin pour la gestion automatique des ressources
mixin ResourceManagerMixin<T extends StatefulWidget> on State<T> {
  final List<String> _resourceKeys = [];

  void registerResource(String key) {
    _resourceKeys.add(key);
  }

  void unregisterResource(String key) {
    _resourceKeys.remove(key);
    ResourceManager().cancelTimer(key);
  }

  @override
  void dispose() {
    // Nettoyage automatique des ressources
    for (final key in _resourceKeys) {
      ResourceManager().cancelTimer(key);
    }
    _resourceKeys.clear();
    super.dispose();
  }

  void safeSetState(VoidCallback fn) {
    ResourceManager.safeSetState(this, fn);
  }

  bool canMakeApiCall(String key, {Duration cooldown = const Duration(seconds: 2)}) {
    return ResourceManager().canMakeApiCall(key, cooldown: cooldown);
  }
}
