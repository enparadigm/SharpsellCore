import 'package:sharpsell/smartsell/features/commwiz/services/sse/sse_transport.dart';
// Dio can stream on IO but not on web — see SseTransport for why.
import 'package:sharpsell/smartsell/features/commwiz/services/sse/sse_transport_io.dart'
    if (dart.library.html) 'package:sharpsell/smartsell/features/commwiz/services/sse/sse_transport_web.dart'
    as impl;

/// Returns the SSE transport for the current platform.
SseTransport createSseTransport() => impl.createSseTransport();
