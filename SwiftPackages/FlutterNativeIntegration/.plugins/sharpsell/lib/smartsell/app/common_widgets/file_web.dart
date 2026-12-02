import 'dart:typed_data';

import 'package:flutter_svg/src/utilities/_file_none.dart' as none;
class File extends none.File{



  @override
  // TODO: implement path
  String get path => throw UnimplementedError();

  @override
  Future<Uint8List> readAsBytes() {
    // TODO: implement readAsBytes
    throw UnimplementedError();
  }

  @override
  Uint8List readAsBytesSync() {
    // TODO: implement readAsBytesSync
    throw UnimplementedError();
  }

  File(String file);
}