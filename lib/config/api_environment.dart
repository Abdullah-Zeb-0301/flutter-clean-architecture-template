import 'dart:io';

import 'package:muebly/config/flavor_config.dart';
import 'package:muebly/config/remote_config.dart';
import 'package:muebly/core/di/injector.dart';

/// API Environments & Configurations
enum ApiEnvironment {
  production(
    baseUrl: 'https://rentmebeach-backend-dev.onrender.com/',
    apiVersion: 'api',
    mapboxAPIKey:
        '
    stripePublishableKey:
        '
    appsflyerDevKey: 'YOUR_APPSFLYER_DEV_KEY',
    appsflyerAppIdIOS: 'YOUR_IOS_APP_ID',
    appsflyerOneLinkTemplate: 'rentmebeach.onelink.me/XXXX',
    googleClientIdAndroid:
        '633502575537-fubke7jjfk23432iamf27ai1819a9jbl.apps.googleusercontent.com',
    googleClientIdIOS:
        '633502575537-qr6ral32tptadb51fl0ndmkb3lnuejl7.apps.googleusercontent.com',
  ),
  staging(
    baseUrl: 'https://rentmebeach-backend-dev.onrender.com/',
    apiVersion: 'api',
    mapboxAPIKey:
        '
    stripePublishableKey:
        '
    appsflyerDevKey: 'YOUR_APPSFLYER_DEV_KEY',
    appsflyerAppIdIOS: 'YOUR_IOS_APP_ID',
    appsflyerOneLinkTemplate: 'rentmebeach.onelink.me/XXXX',
    googleClientIdAndroid:
        '633502575537-cjptoj8v2pphcu0lf7lonnn8fiqr5k9h.apps.googleusercontent.com',
    googleClientIdIOS:
        '633502575537-46pdt2ktcf8fochf440n3m0prr1f49ne.apps.googleusercontent.com',
  ),
  development(
    baseUrl:
        'http://13.60.27.130/', // Default fallback, will be overridden by Remote Config
    apiVersion: 'api',
    mapboxAPIKey:
        '
    stripePublishableKey:
        '
    appsflyerDevKey: 'vuSAbiNtYQZox2izSHfhb7',
    appsflyerAppIdIOS: '6749702367',
    appsflyerOneLinkTemplate: 'rentmebeach.onelink.me/8aXk',
    googleClientIdAndroid:
        '633502575537-cjptoj8v2pphcu0lf7lonnn8fiqr5k9h.apps.googleusercontent.com',
    googleClientIdIOS:
        '633502575537-46pdt2ktcf8fochf440n3m0prr1f49ne.apps.googleusercontent.com',
  );

  const ApiEnvironment({
    required this.baseUrl,
    required this.apiVersion,
    required this.mapboxAPIKey,
    required this.stripePublishableKey,
    required this.appsflyerDevKey,
    required this.appsflyerAppIdIOS,
    required this.appsflyerOneLinkTemplate,
    required this.googleClientIdAndroid,
    required this.googleClientIdIOS,
  });

  final String baseUrl;
  final String apiVersion;
  final String mapboxAPIKey;
  final String stripePublishableKey;
  final String appsflyerDevKey;
  final String appsflyerAppIdIOS;
  final String appsflyerOneLinkTemplate;
  final String googleClientIdAndroid;
  final String googleClientIdIOS;

  /// Get the Google Server Client ID based on the current platform
  String get googleClientId {
    if (Platform.isIOS) {
      return googleClientIdIOS;
    }
    return googleClientIdAndroid;
  }

  /// Get the effective base URL, using Remote Config for development flavor
  static String get effectiveBaseUrl {
    final currentEnv = current;
    if (FlavorConfig.instance.flavor == Flavor.development) {
      try {
        final remoteConfig = Injector.resolve<RemoteConfigService>();
        return remoteConfig.devBaseUrl;
      } catch (_) {
        // Fallback to hardcoded URL if Remote Config not initialized
        return currentEnv.baseUrl;
      }
    }
    return currentEnv.baseUrl;
  }

  /// Get API Environment Based on Current Flavor**
  static ApiEnvironment get current {
    switch (FlavorConfig.instance.flavor) {
      case Flavor.production:
        return ApiEnvironment.production;
      case Flavor.staging:
        return ApiEnvironment.staging;
      case Flavor.development:
        return ApiEnvironment.development;
    }
  }
}
