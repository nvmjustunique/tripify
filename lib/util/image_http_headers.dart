/// Wikimedia and many CDNs reject requests with generic Dart user agents.
/// https://meta.wikimedia.org/wiki/User-Agent_policy
const Map<String, String> kTripifyImageRequestHeaders = {
  'User-Agent': 'Tripify/1.0 (Flutter; educational demo; +https://flutter.dev)',
  'Accept': 'image/avif,image/webp,image/apng,image/*,*/*;q=0.8',
};
