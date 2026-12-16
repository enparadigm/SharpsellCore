import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/common_widgets/legacy_chip_component.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// One card per leftover button constructor — same grain as the old
/// `/textFieldMigration` inventory.
///
/// Open at `/buttonLeftoverOccurrences`. Not linked from any menu.
class ButtonLeftoverOccurrencesScreen extends StatelessWidget {
  const ButtonLeftoverOccurrencesScreen({super.key});

  static void _noop() {}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: BrandColors.grey100,
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.spacing16,
            AppSpacing.spacing16,
            AppSpacing.spacing16,
            AppSpacing.spacing32,
          ),
          children: [
            Text(
              'Button leftovers — every occurrence',
              style: BrandTypography.h3Mob.copyWith(color: BrandColors.black),
            ),
            SizedBox(height: AppSpacing.spacing8),
            Text(
              'Left is the widget still leftover in product. Right is the closest SharpsellButton. '
              'Migrated ButtonText / TextButton / ElevatedButton / OutlinedButton / ShareButton CTAs are omitted.',
              style: BrandTypography.p1Mob.copyWith(color: BrandColors.grey700),
            ),
            _section('TextButton (not CTAs)'),
            ..._pickerLeftoverCards(context),
            _section('LegacyChipComponent'),
            ..._chipCards(context),
            _section('FloatingActionButton'),
            ..._fabCards(context),
            _section('Contact action'),
            ..._contactCards(context),
          ],
        ),
      ),
    );
  }

  static Widget _section(String title) {
    return Padding(
      padding: EdgeInsets.only(
        top: AppSpacing.spacing24,
        bottom: AppSpacing.spacing12,
      ),
      child: Text(
        title,
        style: BrandTypography.h5Mob.copyWith(color: BrandColors.black),
      ),
    );
  }

  static Widget _noMatchLabel() {
    return Text(
      'No SharpsellButton',
      style: BrandTypography.p2Mob.copyWith(color: BrandColors.grey600),
    );
  }

  static SharpsellButton _deprecatedFilled(String label) {
    return SharpsellButton(
      label: label,
      hierarchy: ButtonHierarchy.deprecatedFilled,
      onPressed: _noop,
    );
  }

  List<Widget> _pickerLeftoverCards(BuildContext context) {
    return [
      _Pair(
        title: 'Month-year picker year header',
        source: 'picker_dialog.dart:202',
        verdict: 'No match',
        note: 'Year label plus dropdown arrow. Not a CTA.',
        current: TextButton(
          onPressed: _noop,
          style: TextButton.styleFrom(
            padding: const EdgeInsetsDirectional.fromSTEB(32, 24, 8, 24),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('2026'),
              Icon(Icons.arrow_drop_down),
            ],
          ),
        ),
        proposed: _noMatchLabel(),
      ),
      _Pair(
        title: 'Month-year picker cell',
        source: 'picker.dart:365',
        verdict: 'No match',
        note: 'Selected fill brandSecondaryLight, radius 100. Grid cell, not a CTA.',
        current: TextButton(
          onPressed: _noop,
          style: TextButton.styleFrom(
            backgroundColor: context.theme.brandSecondaryLight,
            foregroundColor: Theme.of(context).colorScheme.onSecondary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(100),
            ),
          ),
          child: const Text('Jan'),
        ),
        proposed: _noMatchLabel(),
      ),
    ];
  }

  List<Widget> _chipCards(BuildContext context) {
    Widget selectedChip(String label, {bool textLeftAlign = false}) {
      return LegacyChipComponent(
        onPressed: _noop,
        height: 32,
        radius: 16,
        primary: context.theme.brandSecondaryLight,
        onPrimary: context.theme.white,
        side: BorderSide(color: context.theme.brandSecondaryLight),
        text: label,
        textLeftAlign: textLeftAlign,
        textStyle: context.theme.textTheme.heading3Light,
      );
    }

    return [
      _Pair(
        title: 'Filter chips section header',
        source: 'filter_chips_section_header.dart:137',
        verdict: 'Not easy',
        note: 'Selected chip. deprecatedFilled is only the fill.',
        current: selectedChip('Equity'),
        proposed: _deprecatedFilled('Equity'),
      ),
      _Pair(
        title: 'MF category list',
        source: 'mf_category_list.dart:33',
        verdict: 'Not easy',
        note: 'Selected subcategory chip in a 32px-tall list.',
        current: selectedChip('Large cap'),
        proposed: _deprecatedFilled('Large cap'),
      ),
      _Pair(
        title: 'Presentation category list',
        source: 'presentation_category_list.dart:35',
        verdict: 'Not easy',
        note: 'Selected fill, brand border, left-aligned label.',
        current: selectedChip('Retail', textLeftAlign: true),
        proposed: _deprecatedFilled('Retail'),
      ),
      _Pair(
        title: 'Manager dashboard category',
        source: 'manager_dashboard.dart:411',
        verdict: 'Not easy',
        note: 'Selected sub-dashboard chip.',
        current: selectedChip('Sales'),
        proposed: _deprecatedFilled('Sales'),
      ),
    ];
  }

  List<Widget> _fabCards(BuildContext context) {
    Widget shareFab(Object heroTag) {
      return FloatingActionButton.small(
        heroTag: heroTag,
        onPressed: _noop,
        backgroundColor: context.theme.brandPrimaryLight,
        child: const Icon(Icons.share_outlined),
      );
    }

    Widget pdfFab({required Object heroTag, required bool enabled}) {
      return FloatingActionButton(
        heroTag: heroTag,
        onPressed: _noop,
        backgroundColor: enabled ? context.theme.white : context.theme.darkGrey2Deprecated,
        child: Icon(Icons.arrow_upward, color: context.theme.black),
      );
    }

    return [
      _Pair(
        title: 'Share FAB',
        source: 'share_fab.dart:41',
        verdict: 'No match',
        note: 'Guide B3: FAB is a different component.',
        current: shareFab('leftover-share-fab'),
        proposed: _noMatchLabel(),
      ),
      _Pair(
        title: 'Expandable share FAB',
        source: 'expandable_share_fab.dart:215',
        verdict: 'No match',
        note: '48×100 share FAB that expands the action row.',
        current: shareFab('leftover-expandable-share-fab'),
        proposed: _noMatchLabel(),
      ),
      _Pair(
        title: 'Expandable share FAB child',
        source: 'expandable_share_fab.dart:296',
        verdict: 'No match',
        note: '32×32 child action on the expandable FAB.',
        current: SizedBox(
          height: 32,
          width: 32,
          child: FloatingActionButton(
            heroTag: 'leftover-expandable-share-fab-child',
            onPressed: _noop,
            backgroundColor: context.theme.brandPrimaryLight,
            child: const Icon(Icons.share_outlined, size: 16),
          ),
        ),
        proposed: _noMatchLabel(),
      ),
      _Pair(
        title: 'PDF previous page',
        source: 'sharpsell_pdf_viewer.dart:280',
        verdict: 'No match',
        note: 'Page arrow. Disabled look when on first page.',
        current: pdfFab(heroTag: 'leftover-pdf-prev', enabled: false),
        proposed: _noMatchLabel(),
      ),
      _Pair(
        title: 'PDF next page',
        source: 'sharpsell_pdf_viewer.dart:308',
        verdict: 'No match',
        note: 'Page arrow.',
        current: pdfFab(heroTag: 'leftover-pdf-next', enabled: true),
        proposed: _noMatchLabel(),
      ),
      _Pair(
        title: 'Certificate detail card',
        source: 'certificate_detail_card.dart:112',
        verdict: 'No match',
        note: 'Certificate share / download FAB.',
        current: FloatingActionButton(
          heroTag: 'leftover-certificate-fab',
          onPressed: _noop,
          backgroundColor: context.theme.brandPrimaryLight,
          child: const Icon(Icons.share_outlined),
        ),
        proposed: _noMatchLabel(),
      ),
      _Pair(
        title: 'BI expandable FAB (main)',
        source: 'bi_expandable_fab.dart:178',
        verdict: 'No match',
        note: 'BI form FAB.',
        current: shareFab('leftover-bi-fab-main'),
        proposed: _noMatchLabel(),
      ),
      _Pair(
        title: 'BI expandable FAB (child)',
        source: 'bi_expandable_fab.dart:270',
        verdict: 'No match',
        note: 'Child action on the BI FAB.',
        current: shareFab('leftover-bi-fab-child'),
        proposed: _noMatchLabel(),
      ),
      _Pair(
        title: 'Company BI expandable FAB (main)',
        source: 'companies/default/.../bi_expandable_fab.dart:142',
        verdict: 'No match',
        note: 'Company copy of the BI FAB.',
        current: shareFab('leftover-company-bi-fab-main'),
        proposed: _noMatchLabel(),
      ),
      _Pair(
        title: 'Company BI expandable FAB (child)',
        source: 'companies/default/.../bi_expandable_fab.dart:222',
        verdict: 'No match',
        note: 'Company copy child action.',
        current: shareFab('leftover-company-bi-fab-child'),
        proposed: _noMatchLabel(),
      ),
    ];
  }

  List<Widget> _contactCards(BuildContext context) {
    final Color borderColor = context.theme.brandSecondaryLight.withValues(alpha: 0.2);
    return [
      _Pair(
        title: 'LMS ContactActionButton',
        source: 'contact_action_buttons.dart (Call / WhatsApp pills)',
        verdict: 'No match',
        note: 'White pill, round icon, label. Six constructors in this file; same widget, config labels. Guide B3: do not approximate.',
        current: Material(
          color: Colors.transparent,
          child: Ink(
            decoration: BoxDecoration(
              color: context.theme.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: borderColor),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.call_outlined, color: context.theme.iconGrey, size: 20),
                  const SizedBox(width: 8),
                  Text('Call', style: context.theme.textTheme.heading4Dark),
                ],
              ),
            ),
          ),
        ),
        proposed: _noMatchLabel(),
      ),
      _Pair(
        title: 'Commwiz Save contact',
        source: 'contact_bubble.dart:132',
        verdict: 'No match',
        note: 'Private _ContactActionButton inside a chat contact bubble.',
        current: Text(
          'Save contact',
          style: BrandTypography.p1Mob.copyWith(
            color: BrandColors.brandSecondaryLight,
          ),
        ),
        proposed: _noMatchLabel(),
      ),
    ];
  }
}

class _Pair extends StatelessWidget {
  const _Pair({
    required this.title,
    required this.source,
    required this.verdict,
    required this.note,
    required this.current,
    required this.proposed,
  });

  final String title;
  final String source;
  final String verdict;
  final String note;
  final Widget current;
  final Widget proposed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.spacing16),
      child: Material(
        color: BrandColors.white,
        borderRadius: BorderRadius.circular(AppSpacing.spacing8),
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.spacing16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(child: Text(title, style: BrandTypography.h5Mob)),
                  Text(
                    verdict,
                    style: BrandTypography.h5Mob.copyWith(
                      color: verdict == 'Easy' ? BrandColors.successDark : BrandColors.grey600,
                    ),
                  ),
                ],
              ),
              SizedBox(height: AppSpacing.spacing4),
              Text(
                source,
                style: BrandTypography.p2Mob.copyWith(color: BrandColors.grey600),
              ),
              SizedBox(height: AppSpacing.spacing4),
              Text(
                note,
                style: BrandTypography.p2Mob.copyWith(color: BrandColors.grey600),
              ),
              SizedBox(height: AppSpacing.spacing16),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _Pane(label: 'Current', child: current)),
                  SizedBox(width: AppSpacing.spacing12),
                  Expanded(child: _Pane(label: 'SharpsellButton', child: proposed)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Pane extends StatelessWidget {
  const _Pane({
    required this.label,
    required this.child,
  });

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          label,
          style: BrandTypography.p2Mob.copyWith(color: BrandColors.grey400),
        ),
        SizedBox(height: AppSpacing.spacing8),
        ColoredBox(
          color: BrandColors.grey100,
          child: Padding(
            padding: EdgeInsets.all(AppSpacing.spacing12),
            child: Align(alignment: Alignment.centerLeft, child: child),
          ),
        ),
      ],
    );
  }
}
