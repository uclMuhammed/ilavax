import 'package:core/core.dart';
import 'package:flutter/material.dart';

class FabModel {
  NoteType? name;
  IconData? icon;
  String? route;

  FabModel({
    this.name,
    this.icon,
    this.route,
  });
}

final fabModel = [
  FabModel(
    name: NoteType.list,
    icon: Icons.list,
    route: Routes.plansDetail.path,
  ),
  FabModel(
    name: NoteType.note,
    icon: Icons.edit,
    route: Routes.plansDetail.path,
  ),
  FabModel(
    name: NoteType.board,
    icon: Icons.dashboard_customize,
    route: Routes.plansDetail.path,
  ),
];
