import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_content.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/utils/share_upload_file_info.dart';

void main() {
  group('ShareUploadFileInfo', () {
    test('preview bytes default to plugin.png', () {
      final ShareUploadFileInfo info = ShareUploadFileInfo.fromContent(
        CommwizShareContent(
          pluginName: 'digital_visiting_card',
          contentType: CommwizShareContentType.image,
          previewBytes: Uint8List.fromList(const <int>[1, 2, 3]),
        ),
      );

      expect(info.fileName, 'digital_visiting_card.png');
      expect(info.fileType, 'png');
    });

    test('pdf preview bytes use plugin.pdf', () {
      final ShareUploadFileInfo info = ShareUploadFileInfo.fromContent(
        CommwizShareContent(
          pluginName: 'customer_presentation',
          contentType: CommwizShareContentType.document,
          previewBytes: Uint8List.fromList(const <int>[1, 2, 3]),
        ),
      );

      expect(info.fileName, 'customer_presentation.pdf');
      expect(info.fileType, 'pdf');
    });

    test('gif preview bytes keep gif when the source URL ends with .gif', () {
      final ShareUploadFileInfo info = ShareUploadFileInfo.fromContent(
        CommwizShareContent(
          pluginName: 'poster_of_the_day',
          contentType: CommwizShareContentType.image,
          contentTypeUrl: 'https://cdn.example.com/loop.gif?token=1',
          previewBytes: Uint8List.fromList(const <int>[1, 2, 3]),
        ),
      );

      expect(info.fileName, 'poster_of_the_day.gif');
      expect(info.fileType, 'gif');
    });

    test('uses URL basename and jpeg/jpg/png/pdf mapping', () {
      expect(
        ShareUploadFileInfo.fromContent(
          const CommwizShareContent(
            pluginName: 'poster_of_the_day',
            contentTypeUrl: 'https://cdn.example.com/independence-day.jpg',
          ),
        ).fileType,
        'jpg',
      );
      expect(
        ShareUploadFileInfo.fileTypeFromName('card.jpeg'),
        'jpeg',
      );
      expect(
        ShareUploadFileInfo.fileTypeFromName('doc.pdf'),
        'pdf',
      );
      expect(
        ShareUploadFileInfo.fromContent(
          const CommwizShareContent(
            pluginName: 'poster_of_the_day',
            contentTypeUrl: 'https://cdn.example.com/path/poster.png?token=abc',
          ),
        ).fileName,
        'poster.png',
      );
    });

    test('pdf content type falls back when URL has no name', () {
      final ShareUploadFileInfo info = ShareUploadFileInfo.fromContent(
        const CommwizShareContent(
          pluginName: 'marketing_collateral',
          contentType: CommwizShareContentType.document,
        ),
      );

      expect(info.fileName, 'marketing_collateral.pdf');
      expect(info.fileType, 'pdf');
    });
  });
}
