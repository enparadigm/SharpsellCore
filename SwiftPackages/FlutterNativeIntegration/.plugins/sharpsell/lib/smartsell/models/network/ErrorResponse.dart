import 'package:sharpsell/generated/intl/messages_en.dart';

class ErrorResponse {
  ErrorResponse({
    this.success,
    this.message,
    // this.data,
  });

  ErrorResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'] as bool;
    message = json['message'] as String;
    // data = json['data'] != null ? Data.fromJson(json['data'] as Map<String, dynamic>) : null;
  }

  bool? success;
  String? message;

  // Data? data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = success;
    map['message'] = message;
    // if (data != null) {
    //   map['data'] = data!.toJson();
    // }
    return map;
  }
}

// class Data {
//   Data({
//     this.code,
//     this.message,
//   });
//
//   Data.fromJson(Map<String, dynamic> json) {
//     code = json['code'] as int;
//     message = json['message'] as String;
//   }
//
//   int? code;
//   String? message;
//
//   Map<String, dynamic> toJson() {
//     final map = <String, dynamic>{};
//     map['code'] = code;
//     map['message'] = message;
//     return map;
//   }
// }
