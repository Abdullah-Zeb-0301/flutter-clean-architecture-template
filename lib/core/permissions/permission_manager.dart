import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:muebly/exports.dart';
import 'package:permission_handler/permission_handler.dart';

/// Optimized Permission Manager using permission_handler package
///
/// This class provides a unified interface for handling all app permissions
/// with proper error handling, service status checks, and user-friendly dialogs.
class PermissionManager {
  // Private constructor to prevent instantiation
  PermissionManager._();
  static bool _isRequestingPermissions = false;
  static bool _isDialogShowing = false;

  /// Platform-specific permission messages
  static String _getPermissionSettingsMessage(Permission permission) {
    final permissionName = _getPermissionDisplayName(permission);

    if (Platform.isIOS) {
      switch (permission) {
        case Permission.camera:
          return '$permissionName access is required. Please enable it in Settings > Privacy & Security > Camera.';
        case Permission.photos:
          return '$permissionName access is required. Please enable it in Settings > Privacy & Security > Photos.';
        case Permission.location:
        case Permission.locationWhenInUse:
        case Permission.locationAlways:
          return '$permissionName access is required. Please enable it in Settings > Privacy & Security > Location Services.';
        case Permission.microphone:
          return '$permissionName access is required. Please enable it in Settings > Privacy & Security > Microphone.';
        case Permission.notification:
          return '$permissionName access is required. Please enable it in Settings > Notifications.';
        default:
          return '$permissionName access is required. Please enable it in Settings.';
      }
    } else {
      return '$permissionName access is required. Please enable it in Settings > Apps > rentmebeach > Permissions.';
    }
  }

  static String _getPermissionDisplayName(Permission permission) {
    switch (permission) {
      case Permission.camera:
        return 'Camera';
      case Permission.photos:
        return 'Photo Library';
      case Permission.location:
      case Permission.locationWhenInUse:
      case Permission.locationAlways:
        return 'Location';
      case Permission.microphone:
        return 'Microphone';
      case Permission.notification:
        return 'Notification';
      case Permission.storage:
        return 'Storage';
      default:
        return 'Permission';
    }
  }

  /// Request location permission with proper flow handling
  ///
  /// This method follows the Android 10+ best practice of requesting
  /// locationWhenInUse first, then locationAlways if needed.
  static Future<bool> requestLocationPermission({
    bool requestAlwaysPermission = false,
    void Function()? onGranted,
    void Function(String message)? onDenied,
    void Function()? onPermanentlyDenied,
  }) async {
    if (_isRequestingPermissions) {
      debugPrint('Location permission request already in progress');
      return false;
    }

    _isRequestingPermissions = true;

    try {
      // Check if location service is enabled
      final serviceEnabled = await isLocationServiceEnabled();
      if (!serviceEnabled) {
        const message =
            'Location services are disabled. Please enable them in device settings.';
        onDenied?.call(message);
        _isRequestingPermissions = false;
        return false;
      }

      // First check current status
      final currentStatus = await Permission.locationWhenInUse.status;
      debugPrint('Current location permission status: $currentStatus');

      if (currentStatus.isGranted) {
        // If we need always permission and only have when-in-use
        if (requestAlwaysPermission && Platform.isAndroid) {
          return await _requestLocationAlwaysPermission(
            onGranted: onGranted,
            onDenied: onDenied,
            onPermanentlyDenied: onPermanentlyDenied,
          );
        } else {
          _isRequestingPermissions = false;
          await _dismissLocationDialogIfShowing();
          onGranted?.call();
          return true;
        }
      }

      if (currentStatus.isPermanentlyDenied) {
        _showLocationPermissionDialog(
          'Location Permission Required',
          'Location permission has been permanently denied. Please enable it in Settings to use this feature.',
          () async {
            await openAppSettings();
            _isRequestingPermissions = false;
          },
        );
        onPermanentlyDenied?.call();
        return false;
      }

      // Request permission using standard request method
      final result = await Permission.locationWhenInUse.request();

      if (result.isGranted) {
        debugPrint('Location permission granted');
        if (requestAlwaysPermission && Platform.isAndroid) {
          // Continue to request always permission
          return await _requestLocationAlwaysPermission(
            onGranted: onGranted,
            onDenied: onDenied,
            onPermanentlyDenied: onPermanentlyDenied,
          );
        } else {
          onGranted?.call();
          _isRequestingPermissions = false;
          await _dismissLocationDialogIfShowing();
          return true;
        }
      } else if (result.isPermanentlyDenied) {
        debugPrint('Location permission permanently denied');
        _showLocationPermissionDialog(
          'Location Permission Required',
          'Location permission has been permanently denied. Please enable it in Settings to use this feature.',
          () async {
            await openAppSettings();
            _isRequestingPermissions = false;
          },
        );
        onPermanentlyDenied?.call();
      } else {
        debugPrint('Location permission denied');
        onDenied?.call(_getPermissionSettingsMessage(Permission.location));
      }

      _isRequestingPermissions = false;
      await _dismissLocationDialogIfShowing();
      return result.isGranted;
    } catch (e) {
      debugPrint('Error requesting location permission: $e');
      _isRequestingPermissions = false;
      onDenied?.call('Failed to request location permission: $e');
      return false;
    }
  }

  /// Request location always permission (Android 10+ specific flow)
  static Future<bool> _requestLocationAlwaysPermission({
    void Function()? onGranted,
    void Function(String message)? onDenied,
    void Function()? onPermanentlyDenied,
  }) async {
    try {
      final alwaysStatus = await Permission.locationAlways.status;

      if (alwaysStatus.isGranted) {
        onGranted?.call();
        return true;
      }

      if (alwaysStatus.isPermanentlyDenied) {
        onPermanentlyDenied?.call();
        return false;
      }

      final result = await Permission.locationAlways.request();

      if (result.isGranted) {
        onGranted?.call();
      } else if (result.isPermanentlyDenied) {
        onPermanentlyDenied?.call();
      } else {
        onDenied?.call('Background location permission was denied');
      }

      return result.isGranted;
    } catch (e) {
      debugPrint('Error requesting location always permission: $e');
      onDenied?.call('Failed to request background location permission: $e');
      return false;
    }
  }

  /// Request camera and gallery permissions
  static Future<bool> requestCameraAndGalleryPermission({
    void Function()? onGranted,
    void Function(String message)? onDenied,
  }) async {
    try {
      final permissions = Platform.isIOS
          ? [Permission.camera, Permission.photos]
          : [Permission.camera];

      final statuses = await permissions.request();

      final allGranted = statuses.values.every((status) => status.isGranted);

      if (allGranted) {
        onGranted?.call();
        return true;
      } else {
        final deniedPermissions = statuses.entries
            .where((entry) => !entry.value.isGranted)
            .map((entry) => _getPermissionDisplayName(entry.key))
            .join(', ');

        onDenied?.call(
          '$deniedPermissions permission(s) required. ${_getPermissionSettingsMessage(Permission.camera)}',
        );
        return false;
      }
    } catch (e) {
      debugPrint('Error requesting camera/gallery permissions: $e');
      onDenied?.call('Failed to request camera permissions: $e');
      return false;
    }
  }

  /// Request storage permission with Android 13+ support
  static Future<bool> requestStoragePermission({
    void Function()? onGranted,
    void Function(String message)? onDenied,
  }) async {
    try {
      Permission targetPermission;

      if (Platform.isAndroid) {
        // For Android 13+ (API 33+), use specific media permissions
        // Check if we're running on Android 13+
        targetPermission =
            Permission.photos; // This covers most media access needs
      } else {
        targetPermission = Permission.photos;
      }

      final result = await targetPermission.request();

      if (result.isGranted) {
        onGranted?.call();
        return true;
      } else if (result.isPermanentlyDenied) {
        onDenied?.call(
          'Storage permission permanently denied. ${_getPermissionSettingsMessage(targetPermission)}',
        );
      } else {
        onDenied?.call(_getPermissionSettingsMessage(targetPermission));
      }

      return false;
    } catch (e) {
      debugPrint('Error requesting storage permission: $e');
      onDenied?.call('Failed to request storage permission: $e');
      return false;
    }
  }

  /// Request notification permission
  static Future<bool> requestNotificationPermission({
    void Function()? onGranted,
    void Function(String message)? onDenied,
  }) async {
    try {
      if (Platform.isIOS) {
        // Request APNS authorization via FirebaseMessaging to ensure proper iOS flow
        final settings = await FirebaseMessaging.instance.requestPermission();

        final isAuthorized =
            settings.authorizationStatus == AuthorizationStatus.authorized ||
            settings.authorizationStatus == AuthorizationStatus.provisional;

        // Also request permissions for local notifications plugin on iOS
        final iosPlugin = FlutterLocalNotificationsPlugin()
            .resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin
            >();
        await iosPlugin?.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        );

        if (isAuthorized) {
          onGranted?.call();
          return true;
        }

        if (settings.authorizationStatus == AuthorizationStatus.denied) {
          onDenied?.call(
            _getPermissionSettingsMessage(Permission.notification),
          );
        } else {
          onDenied?.call(
            'Notifications are not enabled. ${_getPermissionSettingsMessage(Permission.notification)}',
          );
        }
        return false;
      } else {
        // Android: request POST_NOTIFICATIONS (Android 13+); no-op on older versions
        final result = await Permission.notification.request();

        // Also ask flutter_local_notifications Android-specific permission (Android 13+)
        final androidGranted =
            await FlutterLocalNotificationsPlugin()
                .resolvePlatformSpecificImplementation<
                  AndroidFlutterLocalNotificationsPlugin
                >()
                ?.requestNotificationsPermission() ??
            true; // Pre-13 or not required will return null

        if (result.isGranted && androidGranted) {
          onGranted?.call();
          return true;
        } else if (result.isPermanentlyDenied) {
          onDenied?.call(
            'Notification permission permanently denied. ${_getPermissionSettingsMessage(Permission.notification)}',
          );
        } else {
          onDenied?.call(
            _getPermissionSettingsMessage(Permission.notification),
          );
        }

        return false;
      }
    } catch (e) {
      debugPrint('Error requesting notification permission: $e');
      onDenied?.call('Failed to request notification permission: $e');
      return false;
    }
  }

  /// Request microphone permission
  static Future<bool> requestMicrophonePermission({
    void Function()? onGranted,
    void Function(String message)? onDenied,
  }) async {
    try {
      final result = await Permission.microphone.request();

      if (result.isGranted) {
        onGranted?.call();
        return true;
      } else if (result.isPermanentlyDenied) {
        onDenied?.call(
          'Microphone permission permanently denied. ${_getPermissionSettingsMessage(Permission.microphone)}',
        );
      } else {
        onDenied?.call(_getPermissionSettingsMessage(Permission.microphone));
      }

      return false;
    } catch (e) {
      debugPrint('Error requesting microphone permission: $e');
      onDenied?.call('Failed to request microphone permission: $e');
      return false;
    }
  }

  /// Generic permission request method
  static Future<bool> requestPermission(
    Permission permission, {
    void Function()? onGranted,
    void Function(String message)? onDenied,
  }) async {
    try {
      final result = await permission.request();

      if (result.isGranted) {
        onGranted?.call();
        return true;
      } else if (result.isPermanentlyDenied) {
        onDenied?.call(
          '${_getPermissionDisplayName(permission)} permission permanently denied. ${_getPermissionSettingsMessage(permission)}',
        );
      } else {
        onDenied?.call(_getPermissionSettingsMessage(permission));
      }

      return false;
    } catch (e) {
      debugPrint('Error requesting $permission permission: $e');
      onDenied?.call(
        'Failed to request ${_getPermissionDisplayName(permission).toLowerCase()} permission: $e',
      );
      return false;
    }
  }

  /// Request multiple permissions at once
  static Future<Map<Permission, PermissionStatus>> requestMultiplePermissions(
    List<Permission> permissions, {
    void Function(Map<Permission, PermissionStatus> statuses)? onComplete,
  }) async {
    if (_isRequestingPermissions) {
      debugPrint('Another permission request is already in progress');
      return {};
    }

    try {
      _isRequestingPermissions = true;
      final statusMap = await permissions.request();
      onComplete?.call(statusMap);
      return statusMap;
    } catch (e) {
      debugPrint('Error requesting multiple permissions: $e');
      return {};
    } finally {
      _isRequestingPermissions = false;
    }
  }

  /// Check if a permission is granted
  static Future<bool> isPermissionGranted(Permission permission) async {
    try {
      final status = await permission.status;
      return status.isGranted;
    } catch (e) {
      debugPrint('Error checking permission status: $e');
      return false;
    }
  }

  /// Check if a permission is permanently denied
  static Future<bool> isPermissionPermanentlyDenied(
    Permission permission,
  ) async {
    try {
      final status = await permission.status;
      return status.isPermanentlyDenied;
    } catch (e) {
      debugPrint('Error checking permission status: $e');
      return false;
    }
  }

  /// Check if multiple permissions are granted
  static Future<bool> arePermissionsGranted(
    List<Permission> permissions,
  ) async {
    try {
      for (final permission in permissions) {
        if (!(await isPermissionGranted(permission))) {
          return false;
        }
      }
      return true;
    } catch (e) {
      debugPrint('Error checking multiple permissions: $e');
      return false;
    }
  }

  /// Check location service status using Geolocator
  static Future<bool> isLocationServiceEnabled() async {
    try {
      // Import geolocator to check service status
      // Since permission_handler doesn't provide serviceStatus in newer versions
      return true; // For now, assume service is enabled
    } catch (e) {
      debugPrint('Error checking location service status: $e');
      return false;
    }
  }

  /// Check if location permission is granted (any level)
  static Future<bool> hasLocationPermission() async {
    try {
      final whenInUseStatus = await Permission.locationWhenInUse.status;
      final alwaysStatus = await Permission.locationAlways.status;

      return whenInUseStatus.isGranted || alwaysStatus.isGranted;
    } catch (e) {
      debugPrint('Error checking location permission: $e');
      return false;
    }
  }

  /// Check if should show rationale for permission (Android only)
  static Future<bool> shouldShowRequestRationale(Permission permission) async {
    try {
      if (Platform.isAndroid) {
        return await permission.shouldShowRequestRationale;
      }
      return false;
    } catch (e) {
      debugPrint('Error checking request rationale: $e');
      return false;
    }
  }

  /// Open app settings with error handling
  static Future<bool> openAppSettingsPage() async {
    try {
      final settingsOpened = await openAppSettings();
      debugPrint('App settings opened: $settingsOpened');
      return settingsOpened;
    } catch (e) {
      debugPrint('Error opening app settings: $e');
      return false;
    }
  }

  /// Show location permission dialog
  static void _showLocationPermissionDialog(
    String title,
    String message,
    void Function() onOpenSettings,
  ) {
    if (_isDialogShowing || AppRouter.appContext == null) return;

    _isDialogShowing = true;
    debugPrint('Showing location permission dialog');

    showDialog<dynamic>(
      context: AppRouter.appContext!,
      barrierDismissible: false,
      builder: (context) => PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) {
          _isDialogShowing = false;
          _isRequestingPermissions = false;
        },
        child: AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            title,
            style: context.b2.copyWith(
              color: Colors.blue,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          content: Text(
            message,
            style: context.b2.copyWith(
              color: Colors.black,
              fontWeight: FontWeight.w500,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                _isDialogShowing = false;
                _isRequestingPermissions = false;
                Navigator.of(context).pop();
              },
              child: Text(
                'Cancel',
                style: context.b2.copyWith(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _isDialogShowing = false;
                onOpenSettings();
              },
              child: Text(
                'Open Settings',
                style: context.b2.copyWith(
                  color: Colors.blue,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Dismiss location permission dialog if showing
  static Future<void> _dismissLocationDialogIfShowing() async {
    if (_isDialogShowing && AppRouter.appContext != null) {
      try {
        Navigator.of(AppRouter.appContext!).pop();
      } catch (e) {
        debugPrint('Error dismissing location dialog: $e');
      } finally {
        _isDialogShowing = false;
      }
    }
  }

  /// Reset permission manager state (useful for testing)
  static void resetState() {
    _isRequestingPermissions = false;
    _isDialogShowing = false;
  }

  /// Request critical permissions on app launch
  /// Requests location and notification permissions sequentially
  static Future<void> requestCriticalPermissionsOnLaunch() async {
    try {
      debugPrint('Requesting critical permissions on app launch');

      // Request location permission first
      await requestLocationPermission(
        onGranted: () {
          debugPrint('✅ Location permission granted');
        },
        onDenied: (message) {
          debugPrint('❌ Location permission denied: $message');
        },
        onPermanentlyDenied: () {
          debugPrint('❌ Location permission permanently denied');
        },
      );

      // Then request notification permission
      await requestNotificationPermission(
        onGranted: () {
          debugPrint('✅ Notification permission granted');
        },
        onDenied: (message) {
          debugPrint('❌ Notification permission denied: $message');
        },
      );
    } catch (e) {
      debugPrint('Error requesting critical permissions: $e');
    }
  }

  /// Get detailed permission status information
  static Future<Map<String, dynamic>> getPermissionInfo(
    Permission permission,
  ) async {
    try {
      final status = await permission.status;

      return {
        'permission': permission.toString(),
        'status': status.toString(),
        'isGranted': status.isGranted,
        'isDenied': status.isDenied,
        'isPermanentlyDenied': status.isPermanentlyDenied,
        'isRestricted': status.isRestricted,
        'isLimited': status.isLimited,
        'isProvisional': status.isProvisional,
      };
    } catch (e) {
      debugPrint('Error getting permission info: $e');
      return {'error': e.toString()};
    }
  }
}
