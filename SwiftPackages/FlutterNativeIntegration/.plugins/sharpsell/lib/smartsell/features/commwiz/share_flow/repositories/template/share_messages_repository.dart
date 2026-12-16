import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/network/send_share_message_response.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/send_share_media_request.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/send_share_message_request.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/send_share_text_request.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/utils/share_send_failure.dart';
import 'package:sharpsell/smartsell/network/sharpsell_api_service.dart';

class ShareSendMessageResult {
  const ShareSendMessageResult({
    required this.isSuccess,
    this.conversationId,
    this.isFreeFormWindowOpen = false,
    this.message,
  });

  final bool isSuccess;
  final String? conversationId;
  final bool isFreeFormWindowOpen;
  final String? message;
}

class ShareSendMessageException implements Exception {
  const ShareSendMessageException([
    this.message = "Couldn't process your request.",
    this.statusCode,
    this.isNetworkFailure = false,
  ]);

  final String message;
  final int? statusCode;
  final bool isNetworkFailure;

  @override
  String toString() => message;
}

abstract class ShareMessagesRepository {
  Future<ShareSendMessageResult> send(SendShareMessageRequest request);

  Future<ShareSendMessageResult> sendMedia(SendShareMediaRequest request);

  Future<ShareSendMessageResult> sendText(SendShareTextRequest request);
}

/// `POST /pyapi/commwiz/messages`.
class ApiShareMessagesRepository implements ShareMessagesRepository {
  ApiShareMessagesRepository({required this.api});

  final RestClient api;

  @override
  Future<ShareSendMessageResult> send(SendShareMessageRequest request) {
    return _post(request.toJson());
  }

  @override
  Future<ShareSendMessageResult> sendMedia(SendShareMediaRequest request) {
    return _post(request.toJson());
  }

  @override
  Future<ShareSendMessageResult> sendText(SendShareTextRequest request) {
    return _post(request.toJson());
  }

  Future<ShareSendMessageResult> _post(Map<String, dynamic> body) async {
    try {
      final SendShareMessageResponse response = await api.postCommwizMessage(body);
      if (!response.isSuccess) {
        // Dio validateStatus treats 422 as a parsed body, not a throw.
        throw ShareSendMessageException(
          (response.message ?? '').trim().isNotEmpty
              ? response.message!
              : "Couldn't process your request.",
          422,
        );
      }
      return ShareSendMessageResult(
        isSuccess: true,
        conversationId: response.data?.conversationId,
        isFreeFormWindowOpen: response.data?.isFreeFormWindowOpen ?? false,
        message: response.message,
      );
    } on ShareSendMessageException {
      rethrow;
    } catch (e, stackTrace) {
      Log.e('CommWiz - failed to send message: $e\n$stackTrace');
      throw ShareSendMessageException(
        "Couldn't process your request.",
        shareSendStatusCode(e),
        isShareSendNetworkFailure(e),
      );
    }
  }
}
