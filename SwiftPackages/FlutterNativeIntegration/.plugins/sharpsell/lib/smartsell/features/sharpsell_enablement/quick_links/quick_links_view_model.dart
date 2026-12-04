import 'package:flutter/cupertino.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/database/enablement_database/smartsell_database.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';

enum QuickLinksPageState { init, empty, showList }

class QuickLinksViewModel {
  final SmartsellDatabase db;
  ValueNotifier<QuickLinksPageState> state =
      ValueNotifier(QuickLinksPageState.init);
  List<QuickLink> _quickLinks = [];

  QuickLinksViewModel({required this.db});

  Future<void> loadQuickLinks() async {
    _quickLinks = await db.quickLinksDao.getQuickLinks();
    if (_quickLinks.isEmpty) {
      state.value = QuickLinksPageState.empty;
    } else {
      state.value = QuickLinksPageState.showList;
    }
  }

  List<QuickLink> get quickLinks => _quickLinks;
}
