import 'package:sharpsell_design_library/app/app.dart';
import 'package:flutter/material.dart';

/// Static-list wrapper around [SharpsellDropdownBase].
///
/// Handles controlled selection and client-side search filtering over a fixed
/// [options] list. For API-backed or paginated dropdowns, use a dedicated
/// wrapper that supplies options asynchronously.
class SharpsellStaticDropdown extends StatefulWidget {
  final List<DropdownMenuOption> options;
  final String? label;
  final String? hintText;
  final String? helperText;
  final bool isMandatory;
  final bool isSearchable;
  final bool isMultiSelect;
  final bool enabled;
  final int? maxSelections;
  final bool showClearOption;
  final List<DropdownMenuOption>? initialSelectedOptions;
  final ValueChanged<List<DropdownMenuOption>>? onChanged;
  final String? Function(List<DropdownMenuOption>?)? validator;

  const SharpsellStaticDropdown({
    required this.options,
    super.key,
    this.label,
    this.hintText,
    this.helperText,
    this.isMandatory = false,
    this.isSearchable = false,
    this.isMultiSelect = false,
    this.enabled = true,
    this.maxSelections,
    this.showClearOption = true,
    this.initialSelectedOptions,
    this.onChanged,
    this.validator,
  });

  @override
  State<SharpsellStaticDropdown> createState() => _SharpsellStaticDropdownState();
}

class _SharpsellStaticDropdownState extends State<SharpsellStaticDropdown> {
  String _searchQuery = '';
  List<DropdownMenuOption> _selectedOptions = [];

  @override
  void didUpdateWidget(covariant SharpsellStaticDropdown oldWidget) {
    updateInitialSelectedValues();
    super.didUpdateWidget(oldWidget);
  }

  @override
  void initState() {
    super.initState();
    updateInitialSelectedValues();
  }

  void updateInitialSelectedValues(){
    if (widget.initialSelectedOptions != null) {
      _selectedOptions = List.of(widget.initialSelectedOptions!);
    }
  }

  List<DropdownMenuOption> get _filteredOptions {
    if (_searchQuery.isEmpty) return widget.options;

    final query = _searchQuery.toLowerCase();
    return widget.options
        .where((option) => option.label.toString().toLowerCase().contains(query))
        .toList();
  }

  void _onSearchChanged(String query) {
    setState(() => _searchQuery = query);
  }

  void _onMenuClosed() {
    setState(() => _searchQuery = '');
  }

  void _onSelectionChanged(List<DropdownMenuOption> selected) {
    setState(() => _selectedOptions = selected);
    widget.onChanged?.call(selected);
  }

  void _onClearAll() {
    setState(() => _selectedOptions = []);
    widget.onChanged?.call([]);
  }

  @override
  Widget build(BuildContext context) {
    return SharpsellDropdownBase(
      label: widget.label,
      hintText: widget.hintText,
      helperText: widget.helperText,
      isMandatory: widget.isMandatory,
      isSearchable: widget.isSearchable,
      isMultiSelect: widget.isMultiSelect,
      enabled: widget.enabled,
      maxSelections: widget.maxSelections,
      options: _filteredOptions,
      selectedOptions: _selectedOptions,
      loadingState: _filteredOptions.isEmpty && _searchQuery.isNotEmpty
          ? DropdownLoadingState.empty
          : DropdownLoadingState.loaded,
      onSelectionChanged: _onSelectionChanged,
      onSearchChanged: widget.isSearchable ? _onSearchChanged : null,
      onMenuClosed: _onMenuClosed,
      onClearAll: _onClearAll,
      validator: widget.validator,
      showClearOption: widget.showClearOption,
    );
  }
}
