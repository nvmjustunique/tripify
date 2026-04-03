import 'http_user_agent_stub.dart'
    if (dart.library.io) 'http_user_agent_io.dart' as impl;

void applyTripifyHttpUserAgent() => impl.applyTripifyHttpUserAgent();
