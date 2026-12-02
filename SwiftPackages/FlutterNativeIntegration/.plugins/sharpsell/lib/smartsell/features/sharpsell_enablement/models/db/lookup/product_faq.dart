import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart' as j;
import 'package:sharpsell/util/get_youtube_thumbnail_url_command.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';

part 'product_faq.g.dart';

@j.JsonSerializable()
class ProductFAQ implements Insertable<ProductFAQ> {
  final int id;
  final String question;
  @j.JsonKey(name: 'section_id')
  final int sectionId;
  final String? answer;
  final int sequence;
  @j.JsonKey(name: 'video_name')
  final String? videoName;
  @j.JsonKey(name: 'video_description')
  final String? videoDescription;
  @j.JsonKey(name: 'video_url')
  final String? videoUrl;
  @j.JsonKey(name: 'video_thumbnail_url')
  final String? videoThumbnailUrl;
  @j.JsonKey(name: 'share_text')
  final String? shareText;
  @j.JsonKey(name: 'is_share', defaultValue: 0)
  final int? isShare;

  ProductFAQ({
    required this.id,
    required this.sequence,
    required this.sectionId,
    required this.question,
    required this.answer,
    required this.videoName,
    required this.videoDescription,
    required this.videoUrl,
    required this.videoThumbnailUrl,
    required this.shareText,
    this.isShare,
  });

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return LookupProductFaqCompanion(
      id: Value(id),
      sectionId: Value(sectionId),
      question: Value(question),
      sequence: Value(sequence),
      answer: Value(answer),
      videoName: Value(videoName),
      videoDescription: Value(videoDescription),
      videoUrl: Value(videoUrl),
      videoThumbnailUrl: Value(videoThumbnailUrl),
      shareText: Value(shareText),
      isShare: Value(isShare),
    ).toColumns(nullToAbsent);
  }

  bool get isSharable => isShare != 0;

  String get shareTxt => shareText ?? "";

  String get vName => videoName ?? "";

  String get vDescription => videoDescription ?? "";

  String get vUrl => videoUrl ?? "";

  String get vThumbnailUrl {
    if (vUrl.contains('.mp4') || vUrl.contains('.m3u8')) {
      return videoThumbnailUrl ?? "";
    } else {
      return GetYoutubeThumbnailUrlCommand().run(vUrl);
    }
  }

  factory ProductFAQ.fromJson(Map<String, dynamic> json) => _$ProductFAQFromJson(json);

  Map<String, dynamic> toJson() => _$ProductFAQToJson(this);
}
