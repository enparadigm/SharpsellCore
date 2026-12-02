import 'dart:collection';

import 'package:drift/drift.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/content/content_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/ui_models.dart';

part 'directory_dao.g.dart';

@DriftAccessor()
class DirectoryDao extends DatabaseAccessor<SmartsellDatabase>
    with _$DirectoryDaoMixin {
  final SmartsellDatabase db;

  DirectoryDao(this.db) : super(db);

  Future<List<Content>> getAllDirectoryContent({
    required int directoryId,
  }) async {
    final List<SpecificDirectoryContent> userContent =
        await (select(db.mappingSpecificUserDirectoryContent)
              ..where((t) => t.directoryId.equals(directoryId))
              ..orderBy([
                (t) => OrderingTerm(expression: t.sequence),
                (t) => OrderingTerm(expression: t.contentTypeId),
              ]))
            .get();

    final List<DirectoryContent> genericContent =
        await (select(db.mappingUserDirectoryContent)
              ..where((t) => t.directoryId.equals(directoryId))
              ..orderBy([
                (t) => OrderingTerm(expression: t.sequence),
                (t) => OrderingTerm(expression: t.contentTypeId),
              ]))
            .get();

    final List<ContentItem> contentItemList = [];
    for (final element in userContent) {
      contentItemList.add(ContentItem(
        id: element.contentId,
        contentTypeId: element.contentTypeId,
      ),);
    }
    for (final element in genericContent) {
      contentItemList.add(ContentItem(
        id: element.contentId,
        contentTypeId: element.contentTypeId,
      ),);
    }

    final List<Content> result = [];
    await Future.forEach(contentItemList, (ContentItem item) async {
      switch (item.type) {
        case ContentType.directory:
          final DirectoryWithInfo? dir = await getDirectoryById(directoryId: item.id);
          if (dir != null) result.add(dir);
          break;
        case ContentType.poster:
          final PosterWithInfo? poster = await getPosterById(posterId: item.id);
          if (poster != null) result.add(poster);
          break;
        case ContentType.video:
          final Video? video = await getVideoById(videoId: item.id);
          if (video != null) result.add(video);
          break;
        case ContentType.pdf:
          final Pdf? pdf = await getPdfById(pdfId: item.id);
          if (pdf != null) result.add(pdf);
          break;
      }
    });

    return result;
  }

  Future<List<Content>> getAllContent() async {
    final List<SpecificDirectoryContent> userContent =
        await select(db.mappingSpecificUserDirectoryContent).get();
    final List<DirectoryContent> genericContent =
        await select(db.mappingUserDirectoryContent).get();

    final List<ContentItem> contentItemList = [];

    for (final element in userContent) {
      contentItemList.add(ContentItem(
        id: element.contentId,
        contentTypeId: element.contentTypeId,
      ),);
    }

    for (final element in genericContent) {
      contentItemList.add(ContentItem(
        id: element.contentId,
        contentTypeId: element.contentTypeId,
      ),);
    }

    final List<Content> result = [];
    await Future.forEach(contentItemList, (ContentItem item) async {
      switch (item.type) {
        case ContentType.directory:
          final DirectoryWithInfo? dir = await getDirectoryById(directoryId: item.id);
          if (dir != null) result.add(dir);
          break;
        case ContentType.poster:
          final PosterWithInfo? poster = await getPosterById(posterId: item.id);
          if (poster != null) result.add(poster);
          break;
        case ContentType.video:
          final Video? video = await getVideoById(videoId: item.id);
          if (video != null) result.add(video);
          break;
        case ContentType.pdf:
          final Pdf? pdf = await getPdfById(pdfId: item.id);
          if (pdf != null) result.add(pdf);
          break;
      }
    });

    return result;
  }

  Future<HashSet<String>> getFileDownloadUrlsForAllContent() async {
    final List<SpecificDirectoryContent> userContent =
        await select(db.mappingSpecificUserDirectoryContent).get();
    final List<DirectoryContent> genericContent =
        await select(db.mappingUserDirectoryContent).get();

    final List<ContentItem> contentItemList = [];

    for (final element in userContent) {
      contentItemList.add(ContentItem(
        id: element.contentId,
        contentTypeId: element.contentTypeId,
      ),);
    }

    for (final element in genericContent) {
      contentItemList.add(ContentItem(
        id: element.contentId,
        contentTypeId: element.contentTypeId,
      ),);
    }

    final HashSet<String> result = HashSet();

    await Future.forEach(contentItemList, (ContentItem item) async {
      switch (item.type) {
        case ContentType.directory:
          final DirectoryWithInfo? dir = await getDirectoryById(directoryId: item.id);
          if (dir != null) result.add(dir.getFileDownloadUrl());
          break;
        case ContentType.poster:
          final PosterWithInfo? poster = await getPosterById(posterId: item.id);
          if (poster != null) result.add(poster.getFileDownloadUrl());
          break;
        case ContentType.video:
          final Video? video = await getVideoById(videoId: item.id);
          if (video != null) result.add(video.getFileDownloadUrl());
          break;
        case ContentType.pdf:
          final Pdf? pdf = await getPdfById(pdfId: item.id);
          if (pdf != null) result.add(pdf.getFileDownloadUrl());
          break;
      }
    });
    return result;
  }

  Future<DirectoryWithInfo?> getDirectoryById({
    required int directoryId,
  }) async {
    final languages = db.metaDirectoriesLanguage;
    final directory = db.metaDirectories;
    final query = select(directory).join(
      [innerJoin(languages, directory.id.equalsExp(languages.directoryId))],
    )..where(directory.id.equals(directoryId));

    final list = await query.get();
    if (list.isEmpty) return null;
    final Directory dir = list[0].readTable(directory);
    final Map<int, DirectoryLanguage> regionalNames = {};
    for (final element in list) {
      final DirectoryLanguage language = element.readTable(languages);
      regionalNames[language.languageId] = language;
    }
    return DirectoryWithInfo(directory: dir, regionalNames: regionalNames);
  }

  Future<Pdf?> getPdfById({required int pdfId}) async {
    return (select(db.metaPdfs)..where((t) => t.id.equals(pdfId)))
        .getSingleOrNull();
  }

  Future<Video?> getVideoById({required int videoId}) async {
    return (select(db.metaVideos)..where((t) => t.id.equals(videoId)))
        .getSingleOrNull();
  }

  Future<PosterWithInfo?> getPosterById({required int posterId}) async {
    final List<PosterTextElement> textElements =
        await (select(db.metaPostersTextElements)
              ..where((t) => t.posterId.equals(posterId)))
            .get();
    final List<PosterImageElement> imageElements =
        await (select(db.metaPostersImageElements)
              ..where((t) => t.posterId.equals(posterId)))
            .get();
    final Poster? poster = await (select(db.metaPosters)
          ..where((t) => t.id.equals(posterId)))
        .getSingleOrNull();

    if (poster != null) {
      return PosterWithInfo(
        poster: poster,
        posterImageElements: imageElements,
        posterTextElements: textElements,
      );
    } else {
      return null;
    }
  }

  Future<LinkedHashMap<int, Language>> getLanguages(
    Iterable<int> languageIds,
  ) async {
    final LinkedHashMap<int, Language> map = LinkedHashMap();
    final List<Language> list = await (select(db.metaLanguages)
          ..where((t) => t.id.isIn(languageIds))
          ..orderBy([(t) => OrderingTerm(expression: t.sequence)]))
        .get();
    for (final Language language in list) {
      map[language.id] = language;
    }
    return map;
  }

  Future<LinkedHashMap<int, Language>> getAllLanguages() async {
    final LinkedHashMap<int, Language> map = LinkedHashMap();
    final List<Language> list = await (select(db.metaLanguages)
          ..orderBy([(t) => OrderingTerm(expression: t.sequence)]))
        .get();
    for (final Language language in list) {
      map[language.id] = language;
    }
    return map;
  }

  Future<Language?> getLanguageById({required int languageId}) {
    return (select(db.metaLanguages)..where((t) => t.id.equals(languageId)))
        .getSingleOrNull();
  }

  Future<HomeDirectoryContent?> getHomeDirectoryContent() async {
    final List<HomeDirectoryContent> list =
        await select(db.mappingUserHomeDirectoryContent).get();
    if (list.isNotEmpty) {
      return list[0];
    } else {
      return null;
    }
  }

  Future<DirectoryWithInfo?> getDirectoryForContentId({
    required int contentId,
    required int contentTypeId,
  }) async {
    final DirectoryContent? directoryContent =
        await (select(db.mappingUserDirectoryContent)
              ..where((t) => t.contentId.equals(contentId))
              ..where((t) => t.contentTypeId.equals(contentTypeId))
              ..limit(1))
            .getSingleOrNull();

    if (directoryContent != null) {
      return getDirectoryById(directoryId: directoryContent.directoryId);
    }

    final SpecificDirectoryContent? specificDirectoryContent =
        await (select(db.mappingSpecificUserDirectoryContent)
              ..where((t) => t.contentId.equals(contentId))
              ..where((t) => t.contentTypeId.equals(contentTypeId))
              ..limit(1))
            .getSingleOrNull();

    if (specificDirectoryContent != null) {
      return getDirectoryById(
          directoryId: specificDirectoryContent.directoryId,);
    }

    return null;
  }
}
