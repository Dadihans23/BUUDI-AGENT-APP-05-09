@echo off
echo ========================================
echo    Build Android - Six Cash App
echo ========================================
echo.

echo Nettoyage des builds précédents...
flutter clean
echo.

echo Récupération des dépendances...
flutter pub get
echo.

echo Build de l'APK de debug...
flutter build apk --debug
echo.

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo    Build réussi ! 
    echo ========================================
    echo.
    echo APK de debug créé dans: build/app/outputs/flutter-apk/
    echo.
    echo Pour installer sur un appareil connecté:
    echo flutter install
    echo.
) else (
    echo.
    echo ========================================
    echo    Erreur de build !
    echo ========================================
    echo.
    echo Vérifiez les erreurs ci-dessus.
    echo.
)

pause
