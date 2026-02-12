import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:muebly/config/remote_config.dart';
import 'package:muebly/core/api_service/api_service.dart';
import 'package:muebly/core/app_preferences/app_preferences.dart';
import 'package:muebly/core/notifications/firebase_notifications.dart';
import 'package:muebly/core/notifications/local_notification_service.dart';
import 'package:muebly/core/permissions/permission_manager.dart';

abstract class AppModule {
  static late final GetIt _container;

  static Future<void> setup(GetIt container) async {
    _container = container;
    await _setupHive();
    await _setupAppPreferences();
    await _setupRemoteConfig();
    await _setupAPIService();
    await _setupPermissionManager();
    await _setupFirebaseNotifications();
    await _setupLocalNotificationService();
  }

  static Future<void> _setupHive() async {
    await Hive.initFlutter();
  }

  static Future<void> _setupPermissionManager() async {
    PermissionManager.resetState();
  }

  static Future<void> _setupAPIService() async {
    final apiService = ApiService();
    _container.registerSingleton<ApiService>(apiService);
  }

  static Future<void> _setupAppPreferences() async {
    final appPreferences = AppPreferences();
    await appPreferences.init('app-storage');
    _container.registerSingleton<AppPreferences>(appPreferences);
  }

  static Future<void> _setupRemoteConfig() async {
    final remoteConfigService = RemoteConfigService();
    await remoteConfigService.setup();
    _container.registerSingleton<RemoteConfigService>(remoteConfigService);
  }

  static Future<void> _setupFirebaseNotifications() async {
    final firebaseNotificationService = FirebaseNotificationService();
    await firebaseNotificationService.initialize();
    _container.registerSingleton<FirebaseNotificationService>(
      firebaseNotificationService,
    );
  }

  static Future<void> _setupLocalNotificationService() async {
    final instance = LocalNotificationService();
    await instance.initializeLocalNotifications();
    _container.registerSingleton<LocalNotificationService>(instance);
  }
}
