class StabilityConfig {
  // Timeouts critiques
  static const Duration criticalTimeout = Duration(seconds: 10);
  static const Duration networkTimeout = Duration(seconds: 30);
  static const Duration cameraTimeout = Duration(seconds: 15);
  static const Duration splashTimeout = Duration(seconds: 30);
  static const Duration vpnCheckTimeout = Duration(seconds: 5);
  
  // Intervalles de retry
  static const Duration retryDelay = Duration(seconds: 2);
  static const Duration maxRetryDuration = Duration(minutes: 2);
  
  // Limites de tentatives
  static const int maxRetryAttempts = 3;
  static const int maxApiCallsPerMinute = 60;
  static const int maxConcurrentRequests = 5;
  
  // Seuils de mémoire
  static const int maxImageCacheSize = 100 * 1024 * 1024; // 100 MB
  static const int maxHttpCacheSize = 50 * 1024 * 1024; // 50 MB
  static const int maxMemoryUsage = 200 * 1024 * 1024; // 200 MB
  
  // Intervalles de surveillance
  static const Duration healthCheckInterval = Duration(minutes: 5);
  static const Duration memoryCheckInterval = Duration(minutes: 2);
  static const Duration performanceCheckInterval = Duration(minutes: 1);
  
  // Seuils de performance
  static const Duration maxFrameTime = Duration(milliseconds: 16); // 60 FPS
  static const Duration maxBuildTime = Duration(milliseconds: 100);
  static const Duration maxApiResponseTime = Duration(seconds: 10);
  
  // Configuration des erreurs
  static const bool enableAutoRecovery = true;
  static const bool enableGracefulDegradation = true;
  static const bool enableErrorBoundaries = true;
  static const bool enablePerformanceMonitoring = true;
  
  // Configuration des fallbacks
  static const bool enableOfflineMode = true;
  static const bool enableDataSync = true;
  static const bool enableStateRestoration = true;
  
  // Configuration de la sécurité
  static const bool enableInputValidation = true;
  static const bool enableSanitization = true;
  static const bool enableRateLimiting = true;
  
  // Configuration du débogage
  static const bool enableDetailedLogs = false;
  static const bool enablePerformanceLogs = false;
  static const bool enableMemoryLogs = false;
  
  // Configuration des ressources
  static const bool enableLazyLoading = true;
  static const bool enableImageCompression = true;
  static const bool enableCacheOptimization = true;
  
  // Configuration de la navigation
  static const bool enableRouteValidation = true;
  static const bool enableDeepLinkProtection = true;
  static const bool enableNavigationGuards = true;
  
  // Configuration des notifications
  static const bool enablePushNotifications = true;
  static const bool enableLocalNotifications = true;
  static const bool enableNotificationQueue = true;
  
  // Configuration de la caméra
  static const bool enableCameraFallback = true;
  static const bool enableImageProcessing = true;
  static const bool enableFaceDetection = true;
  
  // Configuration de l'authentification
  static const bool enableBiometricFallback = true;
  static const bool enablePinFallback = true;
  static const bool enableSessionPersistence = true;
  
  // Configuration des transactions
  static const bool enableTransactionRetry = true;
  static const bool enableTransactionValidation = true;
  static const bool enableTransactionLogging = true;
  
  // Configuration de la connectivité
  static const bool enableConnectivityMonitoring = true;
  static const bool enableNetworkFallback = true;
  static const bool enableVpnDetection = true;
  
  // Configuration des timeouts spécifiques
  static const Map<String, Duration> specificTimeouts = {
    'login': Duration(seconds: 30),
    'registration': Duration(seconds: 60),
    'transaction': Duration(seconds: 45),
    'camera': Duration(seconds: 20),
    'profile': Duration(seconds: 25),
    'notification': Duration(seconds: 15),
  };
  
  // Configuration des retry spécifiques
  static const Map<String, int> specificRetryAttempts = {
    'login': 3,
    'registration': 2,
    'transaction': 3,
    'camera': 2,
    'profile': 2,
    'notification': 1,
  };
  
  // Configuration des cooldowns
  static const Map<String, Duration> apiCooldowns = {
    'login': Duration(seconds: 5),
    'registration': Duration(seconds: 10),
    'transaction': Duration(seconds: 3),
    'profile': Duration(seconds: 5),
    'notification': Duration(seconds: 2),
  };
}
