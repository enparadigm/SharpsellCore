import 'package:flutter_test/flutter_test.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/commwiz_share_content.dart';

void main() {
  group('CommwizShareContent.previewMediaUrl', () {
    test('uses explicit thumbnail for video and leaves contentTypeUrl alone', () {
      const CommwizShareContent content = CommwizShareContent(
        contentType: CommwizShareContentType.video,
        contentTypeUrl: 'https://cdn.example.com/clip.mp4',
        thumbnailUrl: 'https://cdn.example.com/poster.jpg',
      );

      expect(content.previewMediaUrl, 'https://cdn.example.com/poster.jpg');
      expect(content.contentTypeUrl, 'https://cdn.example.com/clip.mp4');
    });

    test('trims explicit thumbnail', () {
      const CommwizShareContent content = CommwizShareContent(
        contentType: CommwizShareContentType.video,
        contentTypeUrl: 'https://cdn.example.com/clip.mp4',
        thumbnailUrl: '  https://cdn.example.com/poster.jpg  ',
      );

      expect(content.previewMediaUrl, 'https://cdn.example.com/poster.jpg');
    });

    test('YouTube preview stays empty even when a poster is passed', () {
      const CommwizShareContent content = CommwizShareContent(
        contentType: CommwizShareContentType.video,
        contentTypeUrl: 'https://www.youtube.com/watch?v=dQw4w9wgWcQ',
        thumbnailUrl: 'https://img.youtube.com/vi/dQw4w9wgWcQ/mqdefault.jpg',
      );

      expect(content.previewMediaUrl, isEmpty);
      expect(content.contentTypeUrl, 'https://www.youtube.com/watch?v=dQw4w9wgWcQ');
    });

    test('does not use AWS / Dropbox video URL as the preview image', () {
      const CommwizShareContent aws = CommwizShareContent(
        contentType: CommwizShareContentType.video,
        contentTypeUrl: 'https://s3.amazonaws.com/bucket/clip.mp4',
      );
      const CommwizShareContent dropbox = CommwizShareContent(
        contentType: CommwizShareContentType.video,
        contentTypeUrl: 'https://www.dropbox.com/s/abc/clip.mp4',
      );

      expect(aws.previewMediaUrl, isEmpty);
      expect(dropbox.previewMediaUrl, isEmpty);
    });

    test('image and document still preview contentTypeUrl', () {
      const CommwizShareContent image = CommwizShareContent(
        contentType: CommwizShareContentType.image,
        contentTypeUrl: 'https://cdn.example.com/poster.png',
      );
      const CommwizShareContent document = CommwizShareContent(
        contentType: CommwizShareContentType.document,
        contentTypeUrl: 'https://cdn.example.com/plan.pdf',
      );

      expect(image.previewMediaUrl, image.contentTypeUrl);
      expect(document.previewMediaUrl, document.contentTypeUrl);
    });
  });

  group('CommwizShareContent.withResolvedSharePlaceholders', () {
    test('replaces signature tokens the same way native share does', () {
      const CommwizShareContent content = CommwizShareContent(
        shareText: 'Hey #first_name# #last_name# here with #email#',
      );

      final CommwizShareContent resolved = content.withResolvedSharePlaceholders(
        formatShareText: (String text) {
          return text
              .replaceAll('#first_name#', 'Surya')
              .replaceAll('#last_name#', 'K')
              .replaceAll('#email#', 'surya@sharpsell.ai');
        },
      );

      expect(resolved.shareText, 'Hey Surya K here with surya@sharpsell.ai');
    });

    test('leaves empty share text unchanged', () {
      const CommwizShareContent content = CommwizShareContent();
      expect(identical(content.withResolvedSharePlaceholders(), content), isTrue);
    });
  });

  group('CommwizShareContent.templatesApiContentType', () {
    test('YouTube video maps to text', () {
      const CommwizShareContent content = CommwizShareContent(
        contentType: CommwizShareContentType.video,
        contentTypeUrl: 'https://youtu.be/dQw4w9wgWcQ',
      );

      expect(content.isYoutubeVideo, isTrue);
      expect(content.templatesApiContentType, CommwizShareContentType.text);
      expect(content.contentType, CommwizShareContentType.video);
    });

    test('hosted video stays video', () {
      const CommwizShareContent content = CommwizShareContent(
        contentType: CommwizShareContentType.video,
        contentTypeUrl: 'https://cdn.example.com/clip.mp4',
      );

      expect(content.isYoutubeVideo, isFalse);
      expect(content.templatesApiContentType, CommwizShareContentType.video);
    });
  });
}
