@echo off
echo Creating Flutter Clean Architecture Structure...

cd lib

:: ==========================
:: MAIN FILES
:: ==========================
type nul > main_admin.dart
type nul > main_driver.dart
type nul > main_passenger.dart

:: ==========================
:: APP
:: ==========================
mkdir app
type nul > app\app.dart
type nul > app\routes.dart
type nul > app\theme.dart

:: ==========================
:: CORE
:: ==========================
mkdir core
mkdir core\constants
mkdir core\utils
mkdir core\widgets

type nul > core\constants\app_colors.dart
type nul > core\constants\app_sizes.dart
type nul > core\constants\app_strings.dart

type nul > core\utils\validators.dart
type nul > core\utils\helpers.dart

type nul > core\widgets\custom_button.dart
type nul > core\widgets\custom_textfield.dart
type nul > core\widgets\app_loader.dart

:: ==========================
:: DATA
:: ==========================
mkdir data
mkdir data\models
mkdir data\services

type nul > data\models\profile_model.dart
type nul > data\models\ride_model.dart
type nul > data\models\driver_model.dart
type nul > data\models\vehicle_model.dart

type nul > data\services\supabase_service.dart
type nul > data\services\auth_service.dart
type nul > data\services\ride_service.dart

:: ==========================
:: FEATURES
:: ==========================
mkdir features

:: AUTH
mkdir features\auth
mkdir features\auth\presentation
type nul > features\auth\presentation\login_screen.dart
type nul > features\auth\presentation\register_screen.dart

:: CLIENT
mkdir features\client
mkdir features\client\presentation
type nul > features\client\presentation\client_home_screen.dart
type nul > features\client\presentation\booking_screen.dart
type nul > features\client\presentation\history_screen.dart

:: DRIVER
mkdir features\driver
mkdir features\driver\presentation
type nul > features\driver\presentation\driver_home_screen.dart
type nul > features\driver\presentation\ride_request_screen.dart
type nul > features\driver\presentation\earnings_screen.dart

:: ADMIN
mkdir features\admin
mkdir features\admin\presentation
type nul > features\admin\presentation\admin_dashboard.dart
type nul > features\admin\presentation\drivers_validation_screen.dart
type nul > features\admin\presentation\users_management_screen.dart

echo.
echo Structure Created Successfully!
pause
