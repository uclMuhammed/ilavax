import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ilavax/widgets/my_text.dart';

import '../core/utils/constants.dart';

class MyDrawer extends StatefulWidget {
  final List<Widget> menuItems;
  final List<Widget> footerItems;
  const MyDrawer({
    super.key,
    required this.menuItems,
    required this.footerItems,
  });

  @override
  State<MyDrawer> createState() => _MyDrawerState();
}

class _MyDrawerState extends State<MyDrawer> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: MediaQuery.of(context).size.width * 0.5,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      child: Column(
        children: [
          Expanded(
            child: _buildHeader(),
          ),
          Expanded(
            flex: 3,
            child: _buildBody(widget.menuItems),
          ),
          Expanded(
            flex: 3,
            child: _buildFooter(widget.footerItems),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return SizedBox(
      height: AppConstants.largePadding * 2,
      child: Row(
        children: [
          Expanded(
            child: SvgPicture.asset(
              'assets/svg/logo.svg',
              height: 30,
            ),
          ),
          Expanded(
            flex: 2,
            child: const SubHeadingText(text: 'I L A V A X'),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(
    List<Widget> menuItems,
  ) {
    return SizedBox(
      child: Column(
        children: menuItems,
      ),
    );
  }

  Widget _buildFooter(
    List<Widget> footerItems,
  ) {
    return SizedBox(
      child: Column(
        children: footerItems,
      ),
    );
  }
}
