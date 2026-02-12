import 'dart:io';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class UrlHelper {
  /// Launch native maps app with the given coordinates
  /// On iOS: Opens Apple Maps
  /// On Android: Opens Google Maps
  static Future<void> launchMapsWithCoordinates({
    required double latitude,
    required double longitude,
    String? label,
  }) async {
    try {
      final encodedLabel = label != null ? Uri.encodeComponent(label) : '';
      Uri uri;

      if (Platform.isIOS) {
        // Apple Maps URL scheme
        uri = Uri.parse(
          'maps://?daddr=$latitude,$longitude${label != null ? '&q=$encodedLabel' : ''}',
        );
      } else {
        // Google Maps URL scheme for Android
        uri = Uri.parse(
          'geo:$latitude,$longitude?q=$latitude,$longitude${label != null ? '($encodedLabel)' : ''}',
        );
      }

      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        // Fallback to Google Maps web URL
        final webUri = Uri.parse(
          'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude',
        );
        if (await canLaunchUrl(webUri)) {
          await launchUrl(webUri, mode: LaunchMode.externalApplication);
        } else {
          debugPrint('Could not launch maps');
        }
      }
    } catch (e) {
      debugPrint('Error launching maps: $e');
    }
  }

  static Future<void> launchWebsite(String urlString) async {
    try {
      if (!urlString.startsWith('http://') &&
          !urlString.startsWith('https://')) {
        urlString = 'https://$urlString';
      }

      final uri = Uri.parse(urlString);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        debugPrint('Could not launch $urlString');
      }
    } catch (e) {
      debugPrint('Error launching URL: $e');
    }
  }
}
