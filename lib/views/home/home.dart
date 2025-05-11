import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ilavax/model/home_route_model.dart';

import '../../core/providers/firebase_p.dart';
import '../../core/theme/alert_system.dart';
import '../../core/utils/constants.dart';

class Home extends ConsumerStatefulWidget {
  const Home({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _HomeState();
}

class _HomeState extends ConsumerState<Home> {
  final _pageController = PageController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) {
        if (ref.read(firebaseAuthProvider).currentUser?.emailVerified ==
            false) {
          showISnackBar(
            context,
            message: 'Emailinizi doğrulayınız.',
            type: AlertType.warning,
            preffix: IconButton(
              onPressed: () {
                ref
                    .read(firebaseAuthProvider)
                    .currentUser
                    ?.sendEmailVerification()
                    .then(
                  (_) {
                    showISnackBar(
                      context,
                      message: 'Emailinize doğrulama linki gönderildi.',
                      type: AlertType.success,
                    );
                  },
                );
              },
              icon: const Icon(Icons.send),
            ),
          );
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: NavigationBar(
        onDestinationSelected: (int index) {
          ref.read(AppConstants.currentPage.notifier).state = index;
          _pageController.jumpToPage(index);
        },
        selectedIndex: ref.watch(AppConstants.currentPage),
        destinations: homeRoutes
            .map(
              (e) => NavigationDestination(
                icon: Icon(e.icon),
                label: e.title,
              ),
            )
            .toList(),
      ),
      body: PageView(
        physics: const NeverScrollableScrollPhysics(),
        controller: _pageController,
        children: homeRoutes.map((e) => e.route).toList(),
      ),
    );
  }
}
