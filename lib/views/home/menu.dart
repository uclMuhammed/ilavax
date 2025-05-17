import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ilavax/core/utils/constants.dart';
import 'package:ilavax/widgets/my_text.dart';

import '../../widgets/my_drawer.dart';

class Menu extends StatefulHookConsumerWidget {
  const Menu({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _MenuState();
}

class _MenuState extends ConsumerState<Menu> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const HeadingText(text: 'Menu'),
      ),
      drawer: MyDrawer(
        menuItems: _buildMenuItems(),
        footerItems: _buildFooterItems(),
      ),
    );
  }

  List<Widget> _buildMenuItems() {
    return [
      MenuTitle(title: 'N O T L A R', icon: Icons.notes),
      const SizedBox(height: AppConstants.defaultPadding),
      MenuButton(
        title: 'Hızlı Not',
        onTap: () {},
        icon: Icons.list,
      ),
      MenuButton(
        title: 'Notlar',
        onTap: () {},
        icon: Icons.list_alt,
      ),
      MenuButton(
        title: 'Görev',
        onTap: () {},
        icon: Icons.assignment,
      ),
      MenuButton(
        title: 'Proje',
        onTap: () {},
        icon: Icons.folder,
      ),
      MenuButton(
        title: 'Günlük',
        onTap: () {},
        icon: Icons.book,
      ),
    ];
  }

  List<Widget> _buildFooterItems() {
    return [
      MenuTitle(title: 'S A Y A Ç L A R', icon: Icons.watch_later_outlined),
      const SizedBox(height: AppConstants.defaultPadding),
      MenuButton(
        title: 'Alarm',
        onTap: () {},
        icon: Icons.alarm,
      ),
      MenuButton(
        title: 'Takvim',
        onTap: () {},
        icon: Icons.calendar_month,
      ),
      MenuButton(
        title: 'HedefLer',
        onTap: () {},
        icon: Icons.track_changes,
      ),
    ];
  }
}

class MenuButton extends StatelessWidget {
  final String title;
  final Function() onTap;
  final IconData icon;
  const MenuButton({
    super.key,
    required this.title,
    required this.onTap,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
      child: SizedBox(
        height: 40,
        child: Row(
          children: [
            Expanded(
              child: Icon(icon),
            ),
            Expanded(
              flex: 4,
              child: BodyText(text: title),
            ),
          ],
        ),
      ),
    );
  }
}

class MenuTitle extends StatelessWidget {
  final String title;
  final IconData icon;
  const MenuTitle({
    super.key,
    required this.title,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const SizedBox(width: AppConstants.smallPadding),
        Icon(icon),
        const SizedBox(width: AppConstants.smallPadding),
        BodyText(text: title),
      ],
    );
  }
}
