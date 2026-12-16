// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SyncResponse _$SyncResponseFromJson(Map<String, dynamic> json) => SyncResponse(
      code: json['code'] as int,
      data: ContentData.fromJson(json['data'] as Map<String, dynamic>),
      lookupData:
          LookupData.fromJson(json['lookup_data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SyncResponseToJson(SyncResponse instance) =>
    <String, dynamic>{
      'code': instance.code,
      'data': instance.data,
      'lookup_data': instance.lookupData,
    };

ContentData _$ContentDataFromJson(Map<String, dynamic> json) => ContentData(
      mappingSpecificUserDirectoryContent:
          (json['mapping_specific_user_directory_content'] as List<dynamic>)
              .map((e) =>
                  SpecificDirectoryContent.fromJson(e as Map<String, dynamic>))
              .toList(),
      mappingUserDirectoryContent:
          (json['mapping_user_directory_content'] as List<dynamic>)
              .map((e) => DirectoryContent.fromJson(e as Map<String, dynamic>))
              .toList(),
      mappingUserHomeDirectoryContent: (json[
              'mapping_user_home_directory_content'] as List<dynamic>)
          .map((e) => HomeDirectoryContent.fromJson(e as Map<String, dynamic>))
          .toList(),
      metaDirectories: (json['meta_directories'] as List<dynamic>)
          .map((e) => Directory.fromJson(e as Map<String, dynamic>))
          .toList(),
      metaDirectoriesLanguage:
          (json['meta_directories_language'] as List<dynamic>)
              .map((e) => DirectoryLanguage.fromJson(e as Map<String, dynamic>))
              .toList(),
      metaLanguages: (json['meta_languages'] as List<dynamic>)
          .map((e) => Language.fromJson(e as Map<String, dynamic>))
          .toList(),
      metaPdfs: (json['meta_pdfs'] as List<dynamic>)
          .map((e) => Pdf.fromJson(e as Map<String, dynamic>))
          .toList(),
      metaPosters: (json['meta_posters'] as List<dynamic>)
          .map((e) => Poster.fromJson(e as Map<String, dynamic>))
          .toList(),
      metaPostersImageElements: (json['meta_posters_image_elements']
              as List<dynamic>)
          .map((e) => PosterImageElement.fromJson(e as Map<String, dynamic>))
          .toList(),
      metaPostersTextElements:
          (json['meta_posters_text_elements'] as List<dynamic>)
              .map((e) => PosterTextElement.fromJson(e as Map<String, dynamic>))
              .toList(),
      metaVideos: (json['meta_videos'] as List<dynamic>)
          .map((e) => Video.fromJson(e as Map<String, dynamic>))
          .toList(),
      mappingUserHomeBanner: (json['mapping_user_home_banner'] as List<dynamic>)
          .map((e) => HomeBanner.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ContentDataToJson(ContentData instance) =>
    <String, dynamic>{
      'mapping_specific_user_directory_content':
          instance.mappingSpecificUserDirectoryContent,
      'mapping_user_directory_content': instance.mappingUserDirectoryContent,
      'mapping_user_home_directory_content':
          instance.mappingUserHomeDirectoryContent,
      'meta_directories': instance.metaDirectories,
      'meta_directories_language': instance.metaDirectoriesLanguage,
      'meta_languages': instance.metaLanguages,
      'meta_pdfs': instance.metaPdfs,
      'meta_posters': instance.metaPosters,
      'meta_posters_image_elements': instance.metaPostersImageElements,
      'meta_posters_text_elements': instance.metaPostersTextElements,
      'meta_videos': instance.metaVideos,
      'mapping_user_home_banner': instance.mappingUserHomeBanner,
    };

LookupData _$LookupDataFromJson(Map<String, dynamic> json) => LookupData(
      presentationMaster: (json['lookup_presentation_master'] as List<dynamic>)
          .map((e) => Presentation.fromJson(e as Map<String, dynamic>))
          .toList(),
      sectionMaster: (json['lookup_section_master'] as List<dynamic>)
          .map((e) => Section.fromJson(e as Map<String, dynamic>))
          .toList(),
      pageMaster: (json['lookup_page_master'] as List<dynamic>)
          .map((e) => Page.fromJson(e as Map<String, dynamic>))
          .toList(),
      mappingPageToSection:
          (json['lookup_mapping_page_to_section'] as List<dynamic>)
              .map((e) => PageToSection.fromJson(e as Map<String, dynamic>))
              .toList(),
      mappingSectionToPresentation: (json[
              'lookup_mapping_section_to_presentation'] as List<dynamic>)
          .map((e) => SectionToPresentation.fromJson(e as Map<String, dynamic>))
          .toList(),
      lookupQuickLinks: (json['lookup_quick_links'] as List<dynamic>)
          .map((e) => QuickLink.fromJson(e as Map<String, dynamic>))
          .toList(),
      lookUpPageMasterTextElements:
          (json['lookup_page_master_text_elements'] as List<dynamic>)
              .map((e) => PageTextElement.fromJson(e as Map<String, dynamic>))
              .toList(),
      lookupPageMasterImageElements:
          (json['lookup_page_master_image_elements'] as List<dynamic>)
              .map((e) => PageImageElement.fromJson(e as Map<String, dynamic>))
              .toList(),
      lookupProduct: (json['lookup_product'] as List<dynamic>)
          .map((e) => Product.fromJson(e as Map<String, dynamic>))
          .toList(),
      lookupProductCategory: (json['lookup_product_category'] as List<dynamic>)
          .map((e) => ProductCategory.fromJson(e as Map<String, dynamic>))
          .toList(),
      lookupMappingProductSection: (json['lookup_mapping_product_section']
              as List<dynamic>)
          .map((e) => ProductSectionMapping.fromJson(e as Map<String, dynamic>))
          .toList(),
      lookupProductSection: (json['lookup_product_section'] as List<dynamic>)
          .map((e) => ProductSection.fromJson(e as Map<String, dynamic>))
          .toList(),
      lookupProductBulletListMultiple: (json[
              'lookup_product_bulletlist_multiple'] as List<dynamic>)
          .map((e) => ProductBulletMultiple.fromJson(e as Map<String, dynamic>))
          .toList(),
      lookupProductBulletListCollateral:
          (json['lookup_product_bulletlist_collateral'] as List<dynamic>)
              .map((e) =>
                  ProductBulletCollateral.fromJson(e as Map<String, dynamic>))
              .toList(),
      lookupProductFaq: (json['lookup_product_faq'] as List<dynamic>)
          .map((e) => ProductFAQ.fromJson(e as Map<String, dynamic>))
          .toList(),
      lookupProductBenefitCategory: (json['lookup_product_benefit_category']
              as List<dynamic>)
          .map(
              (e) => ProductBenefitCategory.fromJson(e as Map<String, dynamic>))
          .toList(),
      lookupProductBenefit: (json['lookup_product_benefit'] as List<dynamic>)
          .map((e) => ProductBenefit.fromJson(e as Map<String, dynamic>))
          .toList(),
      lookupPresentationCategory: (json['lookup_presentation_category']
              as List<dynamic>)
          .map((e) => PresentationCategory.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$LookupDataToJson(LookupData instance) =>
    <String, dynamic>{
      'lookup_presentation_master': instance.presentationMaster,
      'lookup_section_master': instance.sectionMaster,
      'lookup_page_master': instance.pageMaster,
      'lookup_mapping_page_to_section': instance.mappingPageToSection,
      'lookup_mapping_section_to_presentation':
          instance.mappingSectionToPresentation,
      'lookup_quick_links': instance.lookupQuickLinks,
      'lookup_page_master_text_elements': instance.lookUpPageMasterTextElements,
      'lookup_page_master_image_elements':
          instance.lookupPageMasterImageElements,
      'lookup_product': instance.lookupProduct,
      'lookup_product_category': instance.lookupProductCategory,
      'lookup_mapping_product_section': instance.lookupMappingProductSection,
      'lookup_product_section': instance.lookupProductSection,
      'lookup_product_bulletlist_multiple':
          instance.lookupProductBulletListMultiple,
      'lookup_product_bulletlist_collateral':
          instance.lookupProductBulletListCollateral,
      'lookup_product_faq': instance.lookupProductFaq,
      'lookup_product_benefit_category': instance.lookupProductBenefitCategory,
      'lookup_product_benefit': instance.lookupProductBenefit,
      'lookup_presentation_category': instance.lookupPresentationCategory,
    };
