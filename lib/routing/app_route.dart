import 'package:core/enums/route_enmu.dart';
import 'package:core/repo/auth/auth_repo.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ilavax/routing/shells/app_shell.dart';
import 'package:ilavax/test/test.dart';
import 'package:ilavax/views/plans_detail/plans_detail.dart';
import 'package:ilavax/views/auth/register.dart';
import 'package:ilavax/views/tags/tags.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../views/auth/forgot_pass.dart';
import '../views/auth/login.dart';
import '../views/home/home.dart';
import '../views/profile/profile.dart';
import 'refresh_listinable.dart';
import 'shells/auth_shell.dart';

part 'app_route.g.dart';

final _key = GlobalKey<NavigatorState>();

@riverpod
GoRouter router(Ref ref) {
  return GoRouter(
    navigatorKey: _key,
    initialLocation: Routes.home.value,
    refreshListenable: GoRouterRefreshStream(
      ref.read(authRepoProvider.notifier).authStateChanges,
    ),
    routes: [
      ShellRoute(
        builder: (context, state, child) => AuthShell(child: child),
        routes: [
          GoRoute(
            path: Routes.login.value,
            name: Routes.login.name,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: Login(),
            ),
          ),
          GoRoute(
            path: Routes.register.value,
            name: Routes.register.name,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: Register(),
            ),
          ),
          GoRoute(
            path: Routes.forgotPassword.value,
            name: Routes.forgotPassword.name,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: ForgotPass(),
            ),
          ),
        ],
      ),
      ShellRoute(
        builder: (context, state, child) => AppShell(child: child),
        routes: [
          GoRoute(
            path: Routes.home.value,
            name: Routes.home.name,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: Home(),
            ),
          ),
          GoRoute(
            path: Routes.profile.value,
            name: Routes.profile.name,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: Profile(),
            ),
          ),
          GoRoute(
            path: Routes.plansDetail.value,
            name: Routes.plansDetail.name,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: PlansDetail(),
            ),
          ),
          GoRoute(
            path: Routes.testScreen.value,
            name: Routes.testScreen.name,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: PlanManagementScreen(),
            ),
          ),
          GoRoute(
            path: Routes.tags.value,
            name: Routes.tags.name,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: Tags(),
            ),
          )
        ],
      )
    ],
    redirect: (context, state) {
      final user = FirebaseAuth.instance.currentUser;
      final isAuthPage = state.matchedLocation.startsWith(Routes.login.value) ||
          state.matchedLocation.startsWith(Routes.register.value) ||
          state.matchedLocation.startsWith(Routes.forgotPassword.value);
      if (user == null && !isAuthPage) {
        return Routes.login.value;
      }
      if (user != null && isAuthPage) {
        return Routes.home.value;
      }
      return null;
    },
  );
}
