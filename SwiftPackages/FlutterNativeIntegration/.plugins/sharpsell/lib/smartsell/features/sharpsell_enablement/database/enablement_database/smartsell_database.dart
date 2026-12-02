import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:sharpsell/smartsell/app/common_tasks/log.dart';
import 'package:sharpsell/smartsell/database/dao/daos.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/content/content_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/user/notification.dart';

import 'database_shared.dart';

part 'smartsell_database.g.dart';

@DriftDatabase(
  include: {
    '../tables/content_tables.drift',
    '../tables/lookup_tables.drift',
    '../tables/user_tables.drift'
  },
  daos: [
    SyncDao,
    ProductPresentationDao,
    DirectoryDao,
    QuickLinksDao,
    ProductsDao,
    NotificationDao,
  ],
)
class SmartsellDatabase extends _$SmartsellDatabase {
  SmartsellDatabase._() : super(openConnection());

  @override
  int get schemaVersion => 6;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onUpgrade: (Migrator m, int oldVersion, int newVersion) async {
          await transaction(() async {
            if (oldVersion < 2) {
              await m.addColumn(
                lookupPresentationMaster,
                lookupPresentationMaster.elementCustomerNumber,
              );
            }
            if (oldVersion < 3) {
              try {
                await m.addColumn(
                  lookupPresentationMaster,
                  lookupPresentationMaster.displayName,
                );
              } catch (error) {
                Log.e("Sharpsell Database - $error");
              }
            }
            if (oldVersion < 4) {
              try {
                await m.addColumn(
                  metaPosters,
                  metaPosters.version,
                );
                await m.addColumn(
                  metaPosters,
                  metaPosters.posterMeta,
                );
              } catch (error) {
                Log.e("Sharpsell Database - $error");
              }
            }
            if (oldVersion < 5) {
              try {
                await m.addColumn(lookupProductBulletlistCollateral, lookupProductBulletlistCollateral.shareBulletlistText);
                await m.addColumn(lookupProductBulletlistCollateral, lookupProductBulletlistCollateral.shareOnepagerText);
                await m.addColumn(lookupProductBulletlistCollateral, lookupProductBulletlistCollateral.shareVideoText);
                await m.addColumn(lookupProductBulletlistCollateral, lookupProductBulletlistCollateral.shareBrochureText);
                await m.addColumn(lookupProductBulletlistCollateral, lookupProductBulletlistCollateral.isRelatedCollateral);
                await m.addColumn(lookupProductBulletlistCollateral, lookupProductBulletlistCollateral.relatedCollateralText);

                await m.addColumn(lookupProductBulletlistMultiple, lookupProductBulletlistMultiple.shareText);
                await m.addColumn(lookupProductBulletlistMultiple, lookupProductBulletlistMultiple.isShare);

                await m.addColumn(lookupProductFaq, lookupProductFaq.shareText);
                await m.addColumn(lookupProductFaq, lookupProductFaq.isShare);

                await m.addColumn(lookupProductBenefitCategory, lookupProductBenefitCategory.shareText);
                await m.addColumn(lookupProductBenefitCategory, lookupProductBenefitCategory.isShare);
              } catch (error) {
                Log.e("Sharpsell Database - $error");
              }
            }
            if (oldVersion < 6) {
              try {
                await m.addColumn(lookupProductBenefitCategory, lookupProductBenefitCategory.parametersList);
                await m.addColumn(lookupProductBenefit, lookupProductBenefit.parameterValuesList);
              } catch (error) {
                Log.e("Sharpsell Database - $error");
              }
            }
          });
        },
      );
}

class OpenSmartSellDb {
  static final OpenSmartSellDb _singleton = OpenSmartSellDb._internal();
  late SmartsellDatabase _db;

  factory OpenSmartSellDb() {
    return _singleton;
  }

  OpenSmartSellDb._internal() {
    _db = SmartsellDatabase._();
  }

  static SmartsellDatabase get db {
    return OpenSmartSellDb()._db;
  }
}
