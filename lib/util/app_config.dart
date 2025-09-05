class AppConfig {
  // Configuration des timeouts
  static const int networkTimeoutSeconds = 30;
  static const int cameraInitTimeoutSeconds = 10;
  static const int splashTimeoutSeconds = 30;
  static const int vpnCheckTimeoutSeconds = 5;

  // Configuration des retries
  static const int maxRetryAttempts = 3;
  static const int retryDelaySeconds = 2;

  // Configuration de la mémoire
  static const int maxImageCacheSize = 100 * 1024 * 1024; // 100 MB
  static const int maxHttpCacheSize = 50 * 1024 * 1024; // 50 MB

  // Configuration des erreurs
  static const bool enableCrashlytics = true;
  static const bool enableErrorReporting = true;
  static const bool enablePerformanceMonitoring = true;

  // Configuration de la connectivité
  static const bool enableConnectivityCheck = true;
  static const bool enableVpnCheck = true;
  static const int connectivityCheckIntervalSeconds = 5;

  // Configuration des notifications
  static const bool enablePushNotifications = true;
  static const bool enableLocalNotifications = true;

  // Configuration de la sécurité
  static const bool enableBiometricAuth = true;
  static const bool enableSecureStorage = true;

  // Configuration du débogage
  static const bool enableDebugLogs = false;
  static const bool enablePerformanceLogs = false;

  // Configuration des fallbacks
  static const bool enableOfflineMode = true;
  static const bool enableDataSync = true;

  // Configuration des ressources
  static const bool enableImageCompression = true;
  static const bool enableLazyLoading = true;

  // Configuration des animations
  static const bool enableAnimations = true;
  static const Duration animationDuration = Duration(milliseconds: 300);

  // Configuration de la navigation
  static const bool enableRouteGuards = true;
  static const bool enableDeepLinking = true;

  // Configuration de la localisation
  static const bool enableAutoLanguageDetection = true;
  static const bool enableRtlSupport = true;

  // Configuration des thèmes
  static const bool enableDarkMode = true;
  static const bool enableThemePersistence = true;

  // Configuration de la mise à jour
  static const bool enableAutoUpdate = true;
  static const bool enableUpdateNotifications = true;

  // Configuration de la sauvegarde
  static const bool enableAutoBackup = true;
  static const bool enableCloudSync = true;

  // Configuration de la performance
  static const bool enableImageCaching = true;
  static const bool enableDataCaching = true;
  static const bool enableLazyInitialization = true;

  // Configuration de la stabilité
  static const bool enableErrorBoundaries = true;
  static const bool enableGracefulDegradation = true;
  static const bool enableFallbackUI = true;

  // Configuration de la surveillance
  static const bool enableHealthChecks = true;
  static const bool enablePerformanceTracking = true;
  static const bool enableErrorTracking = true;

  // Configuration de la récupération
  static const bool enableAutoRecovery = true;
  static const bool enableStateRestoration = true;
  static const bool enableSessionPersistence = true;
}
