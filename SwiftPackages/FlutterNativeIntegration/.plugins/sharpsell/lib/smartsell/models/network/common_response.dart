class CommonResponse {
  CommonResponse({
    bool? success,
    String? message,
    String? data,
  }) {
    _success = success;
    _message = message;
    _data = data;
  }

  CommonResponse.fromJson(dynamic json) {
    _success = json['success'] as bool?;
    _message = json['message'] as String?;
    _data = json['data'] as String?;
  }

  bool? _success;
  String? _message;
  String? _data;

  CommonResponse copyWith({
    bool? success,
    String? message,
    String? data,
  }) =>
      CommonResponse(
        success: success ?? _success,
        message: message ?? _message,
        data: data ?? _data,
      );

  bool? get success => _success;

  String? get message => _message;

  String? get data => _data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = _success;
    map['message'] = _message;
    map['data'] = _data;
    return map;
  }
}

class CommonMessageResponse {
  CommonMessageResponse({bool? success, String? message}) {
    _success = success;
    _message = message;
  }

  CommonMessageResponse.fromJson(dynamic json) {
    _success = json['success'] as bool?;
    _message = json['message'] as String?;
  }

  bool? _success;
  String? _message;

  CommonMessageResponse copyWith({
    bool? success,
    String? message,
    String? data,
  }) =>
      CommonMessageResponse(
        success: success ?? _success,
        message: message ?? _message,
      );

  bool? get success => _success;

  String? get message => _message;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = _success;
    map['message'] = _message;
    return map;
  }
}
