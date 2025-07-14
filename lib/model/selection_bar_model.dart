import 'package:flutter/material.dart';

class SelectionBarModel {
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  const SelectionBarModel({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });
}

class SelectionPopupMenuModel {
  final String name;
  final IconData icon;
  final VoidCallback onTap;

  SelectionPopupMenuModel({
    required this.name,
    required this.icon,
    required this.onTap,
  });
}
