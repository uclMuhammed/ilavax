import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:core/core.dart';
import 'package:widget/index.dart';

class HomeAppBar extends ConsumerWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return appBar(context, ref);
  }

  Widget appBar(BuildContext context, WidgetRef ref) {
    final userPP = ref.watch(firebaseAuthProvider).currentUser!.photoURL;
    return AppBar(
      systemOverlayStyle:
          Theme.of(context).brightness == Brightness.light ? SystemUiOverlayStyle.dark : SystemUiOverlayStyle.light,
      automaticallyImplyLeading: false,
      flexibleSpace: Container(
        height: kToolbarHeight,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(200),
          border: Border.all(
            width: 1,
            color: Theme.of(context).colorScheme.primaryContainer,
          ),
          color: Theme.of(context).colorScheme.surface,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            ).leftSmallPadding,
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.6,
              child: MyTextFomField(
                controller: TextEditingController(),
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(
                    vertical: MediaQuery.of(context).size.height * 0.01,
                    horizontal: MediaQuery.of(context).size.width * 0.03,
                  ),
                  border: InputBorder.none,
                  errorBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  disabledBorder: InputBorder.none,
                  hintText: 'Ara...',
                ),
                onChanged: (value) {},
              ),
            ),
            const Spacer(),
            GestureDetector(
              onTap: () => context.push(Routes.profile.value),
              child: Container(
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 4.0,
                      offset: Offset(0, 2), // changes position of shadow
                    ),
                  ],
                ),
                child: CircleAvatar(
                  radius: 22,
                  child: (userPP != null && userPP.isNotEmpty)
                      ? ClipOval(
                          child: Image.network(
                            userPP,
                            width: 40,
                            height: 40,
                            fit: BoxFit.cover,
                          ),
                        )
                      : const Icon(Icons.person),
                ),
              ),
            ).rightSmallPadding,
          ],
        ),
      ).paddingOnly(
        top: MediaQuery.of(context).padding.top + AppConstants.smallPadding,
        right: AppConstants.defaultPadding,
        left: AppConstants.defaultPadding,
      ),
    );
  }
}
