import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';

LazyDatabase openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await FileStore.getDatabasePath();


    final file = File(p.join(dbFolder, 'analytics_db.sqlite'));
    return NativeDatabase(file);
  });
}
