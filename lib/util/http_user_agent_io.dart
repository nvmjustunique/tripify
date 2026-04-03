import 'dart:io';

/// Ensures [HttpClient] uses a descriptive user agent (required by Wikimedia).
void applyTripifyHttpUserAgent() {
  HttpOverrides.global = _TripifyHttpOverrides();
}

class _TripifyHttpOverrides extends HttpOverrides {
  static const _ua = 'Tripify/1.0 (Flutter; educational demo; +https://flutter.dev)';

  @override
  HttpClient createHttpClient(SecurityContext? context) {
    final client = super.createHttpClient(context);
    client.userAgent = _ua;
    return client;
  }
}
