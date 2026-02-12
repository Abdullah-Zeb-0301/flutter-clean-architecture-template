import 'dart:io';

import 'package:muebly/config/flavor_config.dart';
import 'package:muebly/config/remote_config.dart';
import 'package:muebly/core/di/injector.dart';

/// API Environments & Configurations
enum ApiEnvironment {
  production(
    baseUrl: 'https://your-api-url.com/',
    apiVersion: 'api',
    mapboxAPIKey: 'YOUR_MAPBOX_API_KEY',
    stripePublishableKey: 'YOUR_STRIPE_PUBLISHABLE_KEY',
    appsflyerDevKey: 'YOUR_APPSFLYER_DEV_KEY',
    appsflyerAppIdIOS: 'YOUR_IOS_APP_ID',
    appsflyerOneLinkTemplate: 'your-onelink.onelink.me/XXXX',
    googleClientIdAndroid: 'YOUR_GOOGLE_CLIENT_ID_ANDROID',
    googleClientIdIOS: 'YOUR_GOOGLE_CLIENT_ID_IOS',
  ),
  staging(
    baseUrl: 'https://your-staging-api-url.com/',
    apiVersion: 'api',
    mapboxAPIKey: 'YOUR_MAPBOX_API_KEY',
    stripePublishableKey: 'YOUR_STRIPE_PUBLISHABLE_KEY',
    appsflyerDevKey: 'YOUR_APPSFLYER_DEV_KEY',
    appsflyerAppIdIOS: 'YOUR_IOS_APP_ID',
    appsflyerOneLinkTemplate: 'your-onelink.onelink.me/XXXX',
    googleClientIdAndroid: 'YOUR_GOOGLE_CLIENT_ID_ANDROID',
    googleClientIdIOS: 'YOUR_GOOGLE_CLIENT_ID_IOS',
  ),
  development(
    baseUrl: 'http://localhost:8000/',
    apiVersion: 'api',
    mapboxAPIKey: 'YOUR_MAPBOX_API_KEY',
    stripePublishableKey: 'YOUR_STRIPE_PUBLISHABLE_KEY',
    appsflyerDevKey: 'YOUR_APPSFLYER_DEV_KEY',
    appsflyerAppIdIOS: 'YOUR_IOS_APP_ID',
    appsflyerOneLinkTemplate: 'your-onelink.onelink.me/XXXX',
    googleClientIdAndroid: 'YOUR_GOOGLE_CLIENT_ID_ANDROID',
    googleClientIdIOS: 'YOUR_GOOGLE_CLIENT_ID_IOS',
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
