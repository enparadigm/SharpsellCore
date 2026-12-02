class QuizTypePatchResponse {
  QuizTypePatchResponse({
    required this.success,
    this.message,
    this.statusCode,
    this.record,
  });

  final bool success;
  final String? message;
  final int? statusCode;
  final Map<String, dynamic>? record;

  factory QuizTypePatchResponse.fromResponse(
    dynamic data, {
    int? statusCode,
  }) {
    if (data is! Map) {
      return QuizTypePatchResponse(
        success: statusCode != null && statusCode >= 200 && statusCode < 300,
        statusCode: statusCode,
      );
    }

    final map = Map<String, dynamic>.from(data);
    final resolvedStatus = statusCode;
    final success = map['success'] is bool
        ? map['success'] as bool
        : resolvedStatus != null
            ? resolvedStatus >= 200 && resolvedStatus < 300
            : map.containsKey('error') || map.containsKey('error_code')
                ? false
                : true;

    Map<String, dynamic>? record;
    final inner = map['data'];
    if (inner is Map) {
      record = Map<String, dynamic>.from(inner);
    } else {
      record = map;
    }

    return QuizTypePatchResponse(
      success: success,
      message: map['message'] as String? ?? map['detail'] as String?,
      statusCode: statusCode,
      record: record,
    );
  }
}
