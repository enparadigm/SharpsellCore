enum ContentType { directory, poster, video, pdf }

class ContentItem {
  static const directory = 1;
  static const poster = 2;
  static const video = 3;
  static const pdf = 4;

  final int id;
  final int contentTypeId;

  ContentItem({required this.id, required this.contentTypeId});

  ContentType get type {
    if (contentTypeId == directory) return ContentType.directory;
    if (contentTypeId == poster) return ContentType.poster;
    if (contentTypeId == video) return ContentType.video;
    if (contentTypeId == pdf) return ContentType.pdf;
    throw Exception("Unsupported content type : $contentTypeId");
  }
}
