import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/smartsell/app/common_tasks/user_permission_dialog.dart';
import 'package:sharpsell/smartsell/features/commwiz/models/domain/commwiz_search.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/models/share_recipient.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/view_models/commwiz_share_view_model.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/view_models/select_recipient/select_recipient_view_model.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/widgets/select_recipient/recipient_row.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/widgets/select_recipient/recipient_section_header.dart';
import 'package:sharpsell/smartsell/features/commwiz/share_flow/widgets/share_flow_body_loader.dart';
import 'package:sharpsell_design_library/app/app.dart';

/// Select Recipient step body (search, recent, phonebook).
class SelectRecipientWidget extends StatefulWidget {
  const SelectRecipientWidget({super.key});

  @override
  State<SelectRecipientWidget> createState() => _SelectRecipientWidgetState();
}

class _SelectRecipientWidgetState extends State<SelectRecipientWidget> {
  late final TextEditingController _searchController;
  late final SelectRecipientViewModel _recipientVm;

  @override
  void initState() {
    super.initState();
    _recipientVm = context.read<SelectRecipientViewModel>();
    // The shell remounts this step on Add / Confirm. Keep the typed query
    // so Back returns to the same search, not an empty idle picker.
    _searchController = TextEditingController(text: _recipientVm.query);
    WidgetsBinding.instance.addPostFrameCallback((_) => _bootstrap());
  }

  Future<void> _bootstrap() async {
    if (!mounted) return;

    // Already loaded (or mid-search) from the previous mount — do not
    // refetch idle recents / re-prompt contacts.
    if (_recipientVm.isInitialized || _recipientVm.isSearching) return;

    await _recipientVm.loadRecent();
    if (!mounted || !_recipientVm.showPhonebook) return;

    await UserPermissionDialog.requestContactPermission(
      context: context,
      onPermissionAllowed: () {
        if (!mounted) return;
        _recipientVm.loadPhonebook();
      },
    );
  }

  /// Prefills Add New Recipient when the search looks like a phone number.
  String? _seedPhoneFromQuery(String query) {
    final String trimmed = query.trim();
    if (trimmed.isEmpty) return null;
    final String digits = trimmed.replaceAll(RegExp(r'\D'), '');
    if (digits.length >= 3) return trimmed;
    return null;
  }

  void _openAddRecipient(CommwizShareViewModel shareVm) {
    shareVm.openAddRecipient(
      seedPhone: _seedPhoneFromQuery(_recipientVm.query),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Watch share VM only. Query changes must not rebuild the search field
    // or SharpsellTextField remounts and the keyboard drops.
    final CommwizShareViewModel shareVm = context.watch<CommwizShareViewModel>();
    final bool showBack = shareVm.showSelectRecipientBack;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DecoratedBox(
          decoration: const BoxDecoration(
            border: Border(
              bottom: BorderSide(color: BrandColors.grey100),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.spacing16,
              vertical: AppSpacing.spacing12,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: AppSearchBar(
                    controller: _searchController,
                    onTextChanged: _recipientVm.onQueryChanged,
                    hintText: 'Search by name or number',
                  ),
                ),
                // Entry recipient_mode only — not the confirmed contact's
                // source_key. See [CommwizShareViewModel.showAddRecipient].
                if (shareVm.showAddRecipient) ...[
                  const SizedBox(width: AppSpacing.spacing8),
                  _AddRecipientButton(
                    onTap: () => _openAddRecipient(shareVm),
                  ),
                ],
              ],
            ),
          ),
        ),
        Expanded(
          child: _SelectRecipientResults(
            onAddRecipient: () => _openAddRecipient(shareVm),
          ),
        ),
        if (showBack)
          _SelectRecipientBackFooter(
            onBack: shareVm.backToRecipientDetails,
          ),
      ],
    );
  }
}

class _SelectRecipientResults extends StatelessWidget {
  const _SelectRecipientResults({required this.onAddRecipient});

  final VoidCallback onAddRecipient;

  @override
  Widget build(BuildContext context) {
    final SelectRecipientViewModel vm = context.watch<SelectRecipientViewModel>();
    final CommwizShareViewModel shareVm = context.watch<CommwizShareViewModel>();

    final bool showLoading = (vm.isLoading && !vm.isInitialized) ||
        (vm.isLoading && vm.query.trim().length >= vm.minQueryLengthForRemoteSearch);

    if (showLoading) {
      return const ShareFlowBodyLoader(fillRemaining: true);
    }
    if (vm.isQueryTooShort) {
      return const _SearchQueryTooShort();
    }
    if (vm.hasNoSearchResults) {
      return _SearchNoResults(
        showAddRecipient: shareVm.showAddRecipient,
        onAddRecipient: onAddRecipient,
      );
    }
    return _RecipientLists(
      vm: vm,
      showPhonebook: vm.showPhonebook,
      onSelect: shareVm.selectRecipient,
      bottomPadding: AppSpacing.spacing8,
    );
  }
}

class _AddRecipientButton extends StatelessWidget {
  const _AddRecipientButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    const BorderRadius radius = BorderRadius.all(Radius.circular(4));

    return Material(
      color: BrandColors.brandPrimaryLight,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: const SizedBox(
          width: 40,
          height: 40,
          child: Icon(
            Icons.add,
            color: BrandColors.white,
            size: 24,
          ),
        ),
      ),
    );
  }
}

class _RecipientLists extends StatelessWidget {
  const _RecipientLists({
    required this.vm,
    required this.onSelect,
    required this.showPhonebook,
    this.bottomPadding = AppSpacing.spacing24,
  });

  final SelectRecipientViewModel vm;
  final ValueChanged<ShareRecipient> onSelect;
  final bool showPhonebook;
  final double bottomPadding;

  @override
  Widget build(BuildContext context) {
    final String? recentToggle =
        vm.canToggleRecent ? (vm.isRecentExpanded ? 'View Less' : 'View More') : null;

    return ListView(
      padding: EdgeInsets.only(bottom: bottomPadding),
      children: [
        RecipientSectionHeader(
          title: 'Recent Conversations',
          toggleLabel: recentToggle,
          onToggle: recentToggle == null ? null : vm.toggleRecentExpanded,
        ),
        if (vm.isRecentEmpty)
          const _SectionEmptyMessage(message: 'No results found.')
        else
          ...vm.visibleRecent.map(
            (ShareRecipient recipient) => RecipientRow(
              recipient: recipient,
              onTap: () => onSelect(recipient),
            ),
          ),
        if (showPhonebook) ...[
          RecipientSectionHeader(title: 'Phonebook'),
          if (vm.isPhonebookEmpty)
            const _SectionEmptyMessage(message: 'No results found.')
          else
            ...vm.filteredPhonebook.map(
              (ShareRecipient recipient) => RecipientRow(
                recipient: recipient,
                onTap: () => onSelect(recipient),
              ),
            ),
        ],
      ],
    );
  }
}

/// Typed 1–3 characters — hide Recent / Phonebook until search can run.
class _SearchQueryTooShort extends StatelessWidget {
  const _SearchQueryTooShort();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.spacing16),
        child: Text(
          CommwizSearch.tooShortMessage,
          textAlign: TextAlign.center,
          style: BrandTypography.p2Mob.copyWith(
            color: BrandColors.grey600,
          ),
        ),
      ),
    );
  }
}

/// Search miss — Figma Select Recipient `4267:58784`.
///
/// Idle empty still uses per-section copy in [_RecipientLists]. This is only
/// when a runnable query matched nothing.
class _SearchNoResults extends StatelessWidget {
  const _SearchNoResults({
    required this.showAddRecipient,
    required this.onAddRecipient,
  });

  final bool showAddRecipient;
  final VoidCallback onAddRecipient;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.spacing16),
      child: Column(
        children: [
          SizedBox(height: AppSpacing.spacing16),
          Center(
            child: Text(
              'No results found.',
              textAlign: TextAlign.center,
              style: BrandTypography.p2Mob.copyWith(
                color: BrandColors.grey600,
              ),
            ),
          ),
          SizedBox(height: AppSpacing.spacing16),
          if (showAddRecipient)
            SharpsellButton(
              hierarchy: ButtonHierarchy.grey,
              label: 'Add new recipient',
              leftIcon: const Icon(
                Icons.add,
                size: 20,
                color: BrandColors.black,
              ),
              onPressed: onAddRecipient,
            ),
        ],
      ),
    );
  }
}

class _SectionEmptyMessage extends StatelessWidget {
  const _SectionEmptyMessage({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.spacing16,
        vertical: AppSpacing.spacing16,
      ),
      child: Center(
        child: Text(
          message,
          style: BrandTypography.p2Mob.copyWith(color: BrandColors.grey400),
        ),
      ),
    );
  }
}

/// Pinned footer shown when Select Recipient was opened from Confirm.
///
/// Figma: Select Recipient Bottom sheet `4446:104738` — Page_Footer with a
/// single full-width Back (`linkAccent` / Text).
class _SelectRecipientBackFooter extends StatelessWidget {
  const _SelectRecipientBackFooter({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Divider(height: 1, color: BrandColors.grey100),
        Padding(
          padding: const EdgeInsets.all(AppSpacing.spacing16),
          child: SizedBox(
            width: double.infinity,
            child: SharpsellButton(
              hierarchy: ButtonHierarchy.text,
              label: 'Back',
              onPressed: onBack,
            ),
          ),
        ),
      ],
    );
  }
}
