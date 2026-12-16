import 'package:flutter/material.dart';

class ExpandableShareFabChildInfo {
  final VoidCallback onClick;
  final String? imageUrl;
  final Widget? iconWidget;
  final Color? imageFilter;
  final String text;

  const ExpandableShareFabChildInfo({
    required this.onClick,
    this.imageUrl,
    this.iconWidget,
    required this.text,
    this.imageFilter,
  });
}
