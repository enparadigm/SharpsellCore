
import 'dart:convert';
import 'dart:typed_data';

extension FileExtension on Uint8List? {
  String get toBase64 => this != null ? base64.encode(this!.toList()) : "";
}
