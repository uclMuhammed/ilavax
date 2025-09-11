import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'my_text.dart';

class MyDrawer extends StatefulWidget {
  final List<Widget> bodyItems;
  final List<Widget> footerItems;
  final List tags;
  const MyDrawer({
    super.key,
    required this.bodyItems,
    required this.footerItems,
    this.tags = const [],
  });

  @override
  State<MyDrawer> createState() => _MyDrawerState();
}

class _MyDrawerState extends State<MyDrawer> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: context.appWidth * 0.6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(AppConstants.defaultBorderRadius),
          bottomRight: Radius.circular(AppConstants.defaultBorderRadius),
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          spacing: AppConstants.defaultPadding,
          children: [
            SizedBox(
              height: MediaQuery.of(context).padding.top -
                  AppConstants.smallPadding,
            ),
            _buildHeader().topDefaultPadding,
            Column(
              children: [
                _buildBody(widget.bodyItems).smallPadding,
                if (widget.tags.isNotEmpty)
                  MenuTitle(title: 'Etiketler', icon: Icons.label).smallPadding,
                _buildTags([...widget.tags]).smallPadding,
              ],
            ),
            _buildFooter(widget.footerItems).smallPadding,
            SizedBox(height: AppConstants.defaultPadding),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return SizedBox(
      height: AppConstants.largePadding,
      child: Row(
        children: [
          Expanded(
            child: SvgPicture.asset(
              'assets/svg/logo.svg',
              width: AppConstants.defaultIconSize,
            ),
          ),
          Expanded(flex: 3, child: const SubHeadingText(text: 'I L A V A X')),
        ],
      ),
    );
  }

  Widget _buildBody(List<Widget> menuItems) {
    return SizedBox(
      child: Column(
        spacing: AppConstants.defaultPadding,
        children: menuItems,
      ),
    );
  }

  Widget _buildTags(List tags) {
    return SizedBox(
        child:
            Column(spacing: AppConstants.defaultPadding, children: [...tags]));
  }

  Widget _buildFooter(List<Widget> footerItems) {
    return SizedBox(
      child: Column(
        spacing: AppConstants.defaultPadding,
        children: footerItems,
      ),
    );
  }
}

class MenuButton extends StatelessWidget {
  final String title;
  final Function() onTap;
  final IconData icon;
  final bool isSelected;
  final Color? color;
  const MenuButton({
    super.key,
    required this.title,
    required this.onTap,
    required this.icon,
    this.isSelected = false,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConstants.smallBorderRadius),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppConstants.smallBorderRadius),
            border: Border.all(
              color: isSelected
                  ? context.primaryColor
                  : color ?? context.onSurfaceColor,
              width: isSelected ? 2 : 1.5,
            ),
          ),
          height: 40,
          child: Row(
            children: [
              Expanded(
                  child: Icon(
                icon,
                color: color ?? context.onSurfaceColor,
              )),
              Expanded(
                flex: 3,
                child: BodyText(text: title),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MenuTitle extends StatelessWidget {
  final String title;
  final IconData icon;
  const MenuTitle({super.key, required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(flex: 1, child: Icon(icon)),
        Expanded(flex: 3, child: BodyText(text: title)),
      ],
    );
  }
}
