import 'package:flutter/material.dart';

import '../views/home/menu.dart';

class DrawerModel {
  final String title;
  final IconData icon;
  final Widget route;

  DrawerModel({
    required this.title,
    required this.icon,
    required this.route,
  });
}

final drawerItems = [
  DrawerModel(
    title: 'Yapılacaklar',
    icon: Icons.list,
    route: const Menu(),
  ),
];
