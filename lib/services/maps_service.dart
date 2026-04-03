import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';

class MapsService {
  /// Opens Google Maps with directions to the given [placeName] in Mumbai.
  static Future<void> openDirections(String placeName) async {
    final encoded = Uri.encodeComponent('$placeName, Mumbai, India');
    final googleMapsUrl = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=$encoded',
    );
    try {
      await launchUrl(googleMapsUrl, mode: LaunchMode.externalApplication);
    } catch (e) {
      debugPrint('Could not launch maps: $e');
    }
  }

  /// Opens Google Maps at a lat/lng coordinate.
  static Future<void> openCoordinates(double lat, double lng, String label) async {
    final encoded = Uri.encodeComponent(label);
    final url = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=$lat,$lng&query_place_id=$encoded',
    );
    try {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } catch (e) {
      debugPrint('Could not launch maps: $e');
    }
  }
}
