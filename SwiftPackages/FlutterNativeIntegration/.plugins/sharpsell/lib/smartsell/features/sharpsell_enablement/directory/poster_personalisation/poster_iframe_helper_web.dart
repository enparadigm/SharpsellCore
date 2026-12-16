import 'dart:html' as html;

import 'package:flutter/foundation.dart';

/// Posts a message to the newest host-matching iframe that is fully inside
/// the viewport, using postMessage (web only). Avoids CSP issues with inline JS.
Future<Map<String, dynamic>> postActionToVisibleIframe({
  required String action,
  required String posterUrl,
}) async {
  if (!kIsWeb) {
    return {'status': 'not_web'};
  }

  try {
    final host = Uri.parse(posterUrl).host;
    final targetOrigin = 'https://$host';

    final iframes = html.document.querySelectorAll('iframe');

    html.IFrameElement? bestIframe;

    // Newest iframes first — leftover frames from prior navigations stay in the DOM
    for (var i = iframes.length - 1; i >= 0; i--) {
      final node = iframes[i];
      if (node is html.IFrameElement) {
        // Skip unrelated plugin iframes
        if (!(node.src?.contains(host) ?? false)) continue;

        try {
          final rect = node.getBoundingClientRect();
          final top = rect.top;
          final left = rect.left;
          final bottom = rect.bottom;
          final right = rect.right;
          final innerHeight = html.window.innerHeight ?? 0;
          final innerWidth = html.window.innerWidth ?? 0;

          // Require iframe fully contained in the viewport (all edges inside)
          if (top >= 0 &&
              left >= 0 &&
              bottom.floor() <= innerHeight &&
              right.floor() <= innerWidth) {
            bestIframe = node;
            break;
          }
        } catch (_) {
          // Reading rect could throw for some cross-origin frames; ignore
        }
      }
    }

    if (bestIframe == null) {
      return {'status': 'no_iframe'};
    }

    final cw = bestIframe.contentWindow;
    if (cw == null) {
      return {'status': 'no_contentWindow'};
    }

    cw.postMessage(action, targetOrigin);

    return {'status': 'ok', 'targetOrigin': targetOrigin};
  } catch (e) {
    return {'status': 'error', 'message': e.toString()};
  }
}
