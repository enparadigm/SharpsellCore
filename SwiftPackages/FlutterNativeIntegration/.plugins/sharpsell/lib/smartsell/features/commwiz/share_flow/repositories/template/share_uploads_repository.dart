import 'dart:math';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/share_upload_response.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_upload_request.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/utils/share_send_failure.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';

/// Thrown when the seller cancels an in-flight share send.
class ShareSendCancelledException implements Exception {
  const ShareSendCancelledException();
}

/// Thrown when presign or S3 PUT fails.
class ShareUploadException implements Exception {
  const ShareUploadException([
    this.message = 'Upload failed',
    this.statusCode,
    this.isNetworkFailure = false,
  ]);

  final String message;
  final int? statusCode;
  final bool isNetworkFailure;

  @override
  String toString() => message;
}

class SharePresignResult {
  const SharePresignResult({
    required this.presignedUrl,
    required this.cdnUrl,
    required this.contentType,
  });

  final String presignedUrl;
  final String cdnUrl;
  final String contentType;
}

abstract class ShareUploadsRepository {
  Future<SharePresignResult> presign(ShareUploadRequest request);

  Future<void> putToPresignedUrl({
    required String presignedUrl,
    required Uint8List bytes,
    required String contentType,
    void Function(int sent, int total)? onProgress,
    bool Function()? isCancelled,
  });
}

/// `POST /pyapi/commwiz/share/uploads` then PUT to the presigned URL.
class ApiShareUploadsRepository implements ShareUploadsRepository {
  ApiShareUploadsRepository({
    required this.api,
    http.Client? httpClient,
  }) : _httpClient = httpClient;

  final RestClient api;
  final http.Client? _httpClient;

  @override
  Future<SharePresignResult> presign(ShareUploadRequest request) async {
    final ShareUploadResponse response = await api.postCommwizShareUploads(request.toJson());
    final ShareUploadData? data = response.data;
    final String presignedUrl = (data?.presignedUrl ?? '').trim();
    final String cdnUrl = (data?.cdnUrl ?? '').trim();
    if (!response.isSuccess || presignedUrl.isEmpty || cdnUrl.isEmpty) {
      throw ShareUploadException(
        (response.message ?? '').trim().isNotEmpty
            ? response.message!
            : 'Could not get an upload URL.',
        response.isSuccess ? null : 422,
      );
    }
    return SharePresignResult(
      presignedUrl: presignedUrl,
      cdnUrl: cdnUrl,
      contentType: (data?.contentType ?? '').trim(),
    );
  }

  @override
  Future<void> putToPresignedUrl({
    required String presignedUrl,
    required Uint8List bytes,
    required String contentType,
    void Function(int sent, int total)? onProgress,
    bool Function()? isCancelled,
  }) async {
    final http.Client client = _httpClient ?? http.Client();
    final bool ownsClient = _httpClient == null;
    try {
      _throwIfCancelled(isCancelled);
      final http.StreamedRequest request = http.StreamedRequest(
        'PUT',
        Uri.parse(presignedUrl),
      );
      request.contentLength = bytes.length;
      if (contentType.isNotEmpty) {
        request.headers['Content-Type'] = contentType;
      }

      final Future<http.StreamedResponse> pending = client.send(request);
      const int chunkSize = 64 * 1024;
      int sent = 0;
      for (int offset = 0; offset < bytes.length; offset += chunkSize) {
        _throwIfCancelled(isCancelled);
        final int end = min(offset + chunkSize, bytes.length);
        request.sink.add(bytes.sublist(offset, end));
        sent = end;
        onProgress?.call(sent, bytes.length);
      }
      await request.sink.close();

      final http.StreamedResponse streamed = await pending;
      _throwIfCancelled(isCancelled);
      if (streamed.statusCode < 200 || streamed.statusCode >= 300) {
        Log.e('CommWiz - presigned PUT failed: ${streamed.statusCode}');
        throw ShareUploadException(
          "Couldn't upload media.",
          streamed.statusCode,
        );
      }
    } on ShareSendCancelledException {
      rethrow;
    } on ShareUploadException {
      rethrow;
    } catch (e, stackTrace) {
      Log.e('CommWiz - presigned PUT failed: $e\n$stackTrace');
      throw ShareUploadException(
        "Couldn't upload media.",
        shareSendStatusCode(e),
        isShareSendNetworkFailure(e),
      );
    } finally {
      if (ownsClient) {
        client.close();
      }
    }
  }

  void _throwIfCancelled(bool Function()? isCancelled) {
    if (isCancelled?.call() == true) {
      throw const ShareSendCancelledException();
    }
  }
}

/// In-memory stub used for UI development and unit tests.
class StubShareUploadsRepository implements ShareUploadsRepository {
  StubShareUploadsRepository({
    this.presignResult,
    this.presignError,
    this.putError,
    this.putStatusOk = true,
    this.delay = Duration.zero,
  });

  final SharePresignResult? presignResult;
  Object? presignError;
  Object? putError;
  bool putStatusOk;
  final Duration delay;

  int presignCalls = 0;
  int putCalls = 0;
  ShareUploadRequest? lastPresignRequest;

  @override
  Future<SharePresignResult> presign(ShareUploadRequest request) async {
    presignCalls++;
    lastPresignRequest = request;
    if (delay > Duration.zero) {
      await Future<void>.delayed(delay);
    }
    if (presignError != null) {
      throw presignError!;
    }
    return presignResult ??
        const SharePresignResult(
          presignedUrl: 'https://example.com/presign',
          cdnUrl: 'https://cdn.example.com/file.jpg',
          contentType: 'image/jpeg',
        );
  }

  @override
  Future<void> putToPresignedUrl({
    required String presignedUrl,
    required Uint8List bytes,
    required String contentType,
    void Function(int sent, int total)? onProgress,
    bool Function()? isCancelled,
  }) async {
    putCalls++;
    if (delay > Duration.zero) {
      await Future<void>.delayed(delay);
    }
    if (isCancelled?.call() == true) {
      throw const ShareSendCancelledException();
    }
    if (putError != null) {
      throw putError!;
    }
    if (!putStatusOk) {
      throw const ShareUploadException("Couldn't upload media.");
    }
    onProgress?.call(bytes.length, bytes.length);
  }
}
