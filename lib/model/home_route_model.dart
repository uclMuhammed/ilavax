import 'package:flutter/material.dart';

import '../views/home/discover.dart';
import '../views/home/message.dart';
import '../views/home/profile.dart';

class HomeRouteModel {
  final String title;
  final IconData icon;
  final Widget route;

  HomeRouteModel({
    required this.title,
    required this.icon,
    required this.route,
  });
}

final homeRoutes = [
  HomeRouteModel(
    title: 'Ana Sayfa',
    icon: Icons.home,
    route: const Discover(),
  ),
  HomeRouteModel(
    title: 'Mesajlar',
    icon: Icons.message,
    route: const Message(),
  ),
  HomeRouteModel(
    title: 'Profil',
    icon: Icons.person,
    route: const Profile(),
  ),
];
