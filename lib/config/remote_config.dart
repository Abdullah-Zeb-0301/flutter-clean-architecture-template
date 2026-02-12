import 'package:firebase_remote_config/firebase_remote_config.dart';

/// Service for managing Firebase Remote Config values
class RemoteConfigService {
  RemoteConfigService({
    FirebaseRemoteConfig? remoteConfig,
  }) : _remoteConfig = remoteConfig ?? FirebaseRemoteConfig.instance;

  final FirebaseRemoteConfig _remoteConfig;

  /// Remote Config parameter keys
  static const String _devBaseUrl = 'dev_base_url';

  /// Default values for Remote Config parameters
  static const Map<String, dynamic> _defaults = {
    _devBaseUrl: 'http://13.60.27.130/',
  };

  /// Initialize and fetch remote config
  Future<void> setup() async {
    await _remoteConfig.setConfigSettings(
      RemoteConfigSettings(
        fetchTimeout: const Duration(minutes: 1),
        minimumFetchInterval: const Duration(minutes: 5),
      ),
    );
    await _remoteConfig.setDefaults(_defaults);
    await _remoteConfig.fetchAndActivate();
  }

  /// Fetch string value from Remote Config
  String _getString(String key) {
    return _remoteConfig.getString(key);
  }

  /// Get the development base URL from Remote Config
  /// Falls back to default if empty
  String get devBaseUrl {
    final url = _getString(_devBaseUrl);
    return url.isNotEmpty ? url : _defaults[_devBaseUrl] as String;
  }
}
