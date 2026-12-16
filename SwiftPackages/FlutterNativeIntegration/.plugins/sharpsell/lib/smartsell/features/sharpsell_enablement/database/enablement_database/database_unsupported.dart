import 'package:drift/drift.dart';

LazyDatabase openConnection() {
  return LazyDatabase(() async {
    throw 'Platform not supported';
  });
}
