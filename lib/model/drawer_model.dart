import 'package:flutter/material.dart';

class DrawerModel {
  final String title;
  final String tag;
  final IconData icon;

  const DrawerModel({
    required this.title,
    required this.tag,
    required this.icon,
  });
}

final drawerModel = [
  const DrawerModel(
    title: 'Home',
    tag: 'home',
    icon: Icons.home_outlined,
  ),
  const DrawerModel(
    title: 'Arşiv',
    tag: 'archive',
    icon: Icons.archive_outlined,
  ),
  const DrawerModel(
    title: 'Çöp Kutusu',
    tag: 'trash',
    icon: Icons.delete_outline,
  ),
  const DrawerModel(
    title: 'Etiket Ekle',
    tag: 'new_label',
    icon: Icons.new_label_outlined,
  ),
];
