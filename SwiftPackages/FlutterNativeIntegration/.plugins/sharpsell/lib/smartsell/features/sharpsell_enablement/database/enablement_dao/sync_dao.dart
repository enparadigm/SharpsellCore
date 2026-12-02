import 'package:drift/drift.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';

part 'sync_dao.g.dart';

@DriftAccessor()
class SyncDao extends DatabaseAccessor<SmartsellDatabase> with _$SyncDaoMixin {
  final SmartsellDatabase db;

  SyncDao(this.db) : super(db);

  void _deleteAllTableContents(Batch b) {
    // lookup deletion
    b.deleteWhere(db.lookupMappingPageToSection, (_) => const Constant(true));
    b.deleteWhere(db.lookupMappingSectionToPresentation, (_) => const Constant(true));
    b.deleteWhere(db.lookupPageMasterImageElements, (_) => const Constant(true));
    b.deleteWhere(db.lookupPageMasterTextElements, (_) => const Constant(true));
    b.deleteWhere(db.lookupPageMaster, (_) => const Constant(true));
    b.deleteWhere(db.lookupPresentationCategory, (_) => const Constant(true));
    b.deleteWhere(db.lookupPresentationMaster, (_) => const Constant(true));
    b.deleteWhere(db.lookupProductBenefit, (_) => const Constant(true));
    b.deleteWhere(db.lookupProductBenefitCategory, (_) => const Constant(true));
    b.deleteWhere(db.lookupSectionMaster, (_) => const Constant(true));
    b.deleteWhere(db.lookupQuickLinks, (_) => const Constant(true));
    b.deleteWhere(db.lookupMappingProductSection, (_) => const Constant(true));
    b.deleteWhere(db.lookupProductBulletlistMultiple, (_) => const Constant(true));
    b.deleteWhere(db.lookupProductBulletlistCollateral, (_) => const Constant(true));
    b.deleteWhere(db.lookupProduct, (_) => const Constant(true));
    b.deleteWhere(db.lookupProductCategory, (_) => const Constant(true));
    b.deleteWhere(db.lookupProductSection, (_) => const Constant(true));
    b.deleteWhere(db.lookupProductFaq, (_) => const Constant(true));

    //content deletion
    b.deleteWhere(db.mappingUserDirectoryContent, (_) => const Constant(true));
    b.deleteWhere(db.mappingUserHomeBanner, (_) => const Constant(true));
    b.deleteWhere(db.mappingUserHomeDirectoryContent, (_) => const Constant(true));
    b.deleteWhere(db.mappingSpecificUserDirectoryContent, (_) => const Constant(true));
    b.deleteWhere(db.metaDirectories, (_) => const Constant(true));
    b.deleteWhere(db.metaLanguages, (_) => const Constant(true));
    b.deleteWhere(db.metaDirectoriesLanguage, (_) => const Constant(true));
    b.deleteWhere(db.metaPdfs, (_) => const Constant(true));
    b.deleteWhere(db.metaPostersImageElements, (_) => const Constant(true));
    b.deleteWhere(db.metaPostersTextElements, (_) => const Constant(true));
    b.deleteWhere(db.metaPosters, (_) => const Constant(true));
    b.deleteWhere(db.metaVideos, (_) => const Constant(true));
  }

  Future<void> sync(SyncResponse syncResponse) async {
    return batch((b) {
      // lookup deletion
      _deleteAllTableContents(b);
      //lookup insertion
      b.insertAll(db.lookupPresentationCategory, syncResponse.lookupData.lookupPresentationCategory);
      b.insertAll(db.lookupPresentationMaster, syncResponse.lookupData.presentationMaster);
      b.insertAll(db.lookupSectionMaster, syncResponse.lookupData.sectionMaster);
      b.insertAll(db.lookupPageMaster, syncResponse.lookupData.pageMaster);
      b.insertAll(db.lookupMappingSectionToPresentation, syncResponse.lookupData.mappingSectionToPresentation);
      b.insertAll(db.lookupMappingPageToSection, syncResponse.lookupData.mappingPageToSection);
      b.insertAll(db.lookupQuickLinks, syncResponse.lookupData.lookupQuickLinks);
      b.insertAll(db.lookupPageMasterImageElements, syncResponse.lookupData.lookupPageMasterImageElements);
      b.insertAll(db.lookupPageMasterTextElements, syncResponse.lookupData.lookUpPageMasterTextElements);
      b.insertAll(db.lookupProductCategory, syncResponse.lookupData.lookupProductCategory);
      b.insertAll(db.lookupProduct, syncResponse.lookupData.lookupProduct);
      b.insertAll(db.lookupMappingProductSection, syncResponse.lookupData.lookupMappingProductSection);
      b.insertAll(db.lookupProductSection, syncResponse.lookupData.lookupProductSection);
      b.insertAll(db.lookupProductBulletlistMultiple, syncResponse.lookupData.lookupProductBulletListMultiple);
      b.insertAll(db.lookupProductBulletlistCollateral, syncResponse.lookupData.lookupProductBulletListCollateral);
      b.insertAll(db.lookupProductFaq, syncResponse.lookupData.lookupProductFaq);
      b.insertAll(db.lookupProductBenefitCategory, syncResponse.lookupData.lookupProductBenefitCategory);
      b.insertAll(db.lookupProductBenefit, syncResponse.lookupData.lookupProductBenefit);

      //content insertion
      b.insertAll(db.metaVideos, syncResponse.data.metaVideos);
      b.insertAll(db.metaPosters, syncResponse.data.metaPosters);
      b.insertAll(db.metaPostersTextElements, syncResponse.data.metaPostersTextElements);
      b.insertAll(db.metaPostersImageElements, syncResponse.data.metaPostersImageElements);
      b.insertAll(db.metaPdfs, syncResponse.data.metaPdfs);
      b.insertAll(db.metaDirectoriesLanguage, syncResponse.data.metaDirectoriesLanguage);
      b.insertAll(db.metaLanguages, syncResponse.data.metaLanguages);
      b.insertAll(db.metaDirectories, syncResponse.data.metaDirectories);
      b.insertAll(db.mappingSpecificUserDirectoryContent, syncResponse.data.mappingSpecificUserDirectoryContent);
      b.insertAll(db.mappingUserHomeDirectoryContent, syncResponse.data.mappingUserHomeDirectoryContent);
      b.insertAll(db.mappingUserHomeBanner, syncResponse.data.mappingUserHomeBanner);
      b.insertAll(db.mappingUserDirectoryContent, syncResponse.data.mappingUserDirectoryContent);
    });
  }

  Future<void> deleteAllTableData() async {
    return batch((b) {
      // lookup deletion
      _deleteAllTableContents(b);
    });
  }

}
