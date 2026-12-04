import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_content.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/repositories/template/share_uploads_repository.dart';

/// Resolves local preview bytes or downloads [CommwizShareContent.contentTypeUrl].
abstract class ShareMediaBytesResolver {
  Future<Uint8List> resolve(CommwizShareContent content);
}

class HttpShareMediaBytesResolver implements ShareMediaBytesResolver {
  HttpShareMediaBytesResolver({http.Client? httpClient}) : _httpClient = httpClient;

  final http.Client? _httpClient;

  @override
  Future<Uint8List> resolve(CommwizShareContent content) async {
    final Uint8List? preview = content.previewBytes;
    if (preview != null && preview.isNotEmpty) {
      return preview;
    }

    final String url = content.contentTypeUrl.trim();
    if (url.isEmpty) {
      throw const ShareUploadException('No media to upload.');
    }

    final http.Client client = _httpClient ?? http.Client();
    final bool ownsClient = _httpClient == null;
    try {
      final http.Response response = await client.get(Uri.parse(url));
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw const ShareUploadException("Couldn't upload media.");
      }
      return response.bodyBytes;
    } finally {
      if (ownsClient) {
        client.close();
      }
    }
  }
}

class StubShareMediaBytesResolver implements ShareMediaBytesResolver {
  StubShareMediaBytesResolver({
    this.bytes,
    this.error,
  });

  final Uint8List? bytes;
  final Object? error;
  int resolveCalls = 0;

  @override
  Future<Uint8List> resolve(CommwizShareContent content) async {
    resolveCalls++;
    if (error != null) {
      throw error!;
    }
    if (content.previewBytes != null && content.previewBytes!.isNotEmpty) {
      return content.previewBytes!;
    }
    return bytes ?? Uint8List.fromList(const <int>[1, 2, 3]);
  }
}
