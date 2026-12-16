import 'package:json_annotation/json_annotation.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/content/content_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';

part 'sync_response.g.dart';

@JsonSerializable()
class SyncResponse {
  final int code;
  final ContentData data;
  @JsonKey(name: 'lookup_data')
  final LookupData lookupData;

  SyncResponse({
    required this.code,
    required this.data,
    required this.lookupData,
  });

  factory SyncResponse.fromJson(Map<String, dynamic> json) =>
      _$SyncResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SyncResponseToJson(this);
}

@JsonSerializable()
class ContentData {
  @JsonKey(name: "mapping_specific_user_directory_content")
  final List<SpecificDirectoryContent> mappingSpecificUserDirectoryContent;
  @JsonKey(name: "mapping_user_directory_content")
  final List<DirectoryContent> mappingUserDirectoryContent;
  @JsonKey(name: "mapping_user_home_directory_content")
  final List<HomeDirectoryContent> mappingUserHomeDirectoryContent;
  @JsonKey(name: "meta_directories")
  final List<Directory> metaDirectories;
  @JsonKey(name: "meta_directories_language")
  final List<DirectoryLanguage> metaDirectoriesLanguage;
  @JsonKey(name: "meta_languages")
  final List<Language> metaLanguages;
  @JsonKey(name: "meta_pdfs")
  final List<Pdf> metaPdfs;
  @JsonKey(name: "meta_posters")
  final List<Poster> metaPosters;
  @JsonKey(name: "meta_posters_image_elements")
  final List<PosterImageElement> metaPostersImageElements;
  @JsonKey(name: "meta_posters_text_elements")
  final List<PosterTextElement> metaPostersTextElements;
  @JsonKey(name: "meta_videos")
  final List<Video> metaVideos;
  @JsonKey(name: "mapping_user_home_banner")
  final List<HomeBanner> mappingUserHomeBanner;

  ContentData({
    required this.mappingSpecificUserDirectoryContent,
    required this.mappingUserDirectoryContent,
    required this.mappingUserHomeDirectoryContent,
    required this.metaDirectories,
    required this.metaDirectoriesLanguage,
    required this.metaLanguages,
    required this.metaPdfs,
    required this.metaPosters,
    required this.metaPostersImageElements,
    required this.metaPostersTextElements,
    required this.metaVideos,
    required this.mappingUserHomeBanner,
  });

  factory ContentData.fromJson(Map<String, dynamic> json) =>
      _$ContentDataFromJson(json);

  Map<String, dynamic> toJson() => _$ContentDataToJson(this);
}

@JsonSerializable()
class LookupData {
  @JsonKey(name: 'lookup_presentation_master')
  final List<Presentation> presentationMaster;

  @JsonKey(name: 'lookup_section_master')
  final List<Section> sectionMaster;

  @JsonKey(name: 'lookup_page_master')
  final List<Page> pageMaster;

  @JsonKey(name: 'lookup_mapping_page_to_section')
  final List<PageToSection> mappingPageToSection;

  @JsonKey(name: 'lookup_mapping_section_to_presentation')
  final List<SectionToPresentation> mappingSectionToPresentation;

  @JsonKey(name: 'lookup_quick_links')
  final List<QuickLink> lookupQuickLinks;

  @JsonKey(name: 'lookup_page_master_text_elements')
  final List<PageTextElement> lookUpPageMasterTextElements;

  @JsonKey(name: 'lookup_page_master_image_elements')
  final List<PageImageElement> lookupPageMasterImageElements;

  @JsonKey(name: 'lookup_product')
  final List<Product> lookupProduct;

  @JsonKey(name: 'lookup_product_category')
  final List<ProductCategory> lookupProductCategory;

  @JsonKey(name: 'lookup_mapping_product_section')
  final List<ProductSectionMapping> lookupMappingProductSection;

  @JsonKey(name: 'lookup_product_section')
  final List<ProductSection> lookupProductSection;

  @JsonKey(name: 'lookup_product_bulletlist_multiple')
  final List<ProductBulletMultiple> lookupProductBulletListMultiple;

  @JsonKey(name: 'lookup_product_bulletlist_collateral')
  final List<ProductBulletCollateral> lookupProductBulletListCollateral;

  @JsonKey(name: 'lookup_product_faq')
  final List<ProductFAQ> lookupProductFaq;

  @JsonKey(name: 'lookup_product_benefit_category')
  final List<ProductBenefitCategory> lookupProductBenefitCategory;

  @JsonKey(name: 'lookup_product_benefit')
  final List<ProductBenefit> lookupProductBenefit;

  @JsonKey(name: 'lookup_presentation_category')
  final List<PresentationCategory> lookupPresentationCategory;

  LookupData({
    required this.presentationMaster,
    required this.sectionMaster,
    required this.pageMaster,
    required this.mappingPageToSection,
    required this.mappingSectionToPresentation,
    required this.lookupQuickLinks,
    required this.lookUpPageMasterTextElements,
    required this.lookupPageMasterImageElements,
    required this.lookupProduct,
    required this.lookupProductCategory,
    required this.lookupMappingProductSection,
    required this.lookupProductSection,
    required this.lookupProductBulletListMultiple,
    required this.lookupProductBulletListCollateral,
    required this.lookupProductFaq,
    required this.lookupProductBenefitCategory,
    required this.lookupProductBenefit,
    required this.lookupPresentationCategory
  });

  factory LookupData.fromJson(Map<String, dynamic> json) =>
      _$LookupDataFromJson(json);

  Map<String, dynamic> toJson() => _$LookupDataToJson(this);
}
