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
    initialLocation: Routes.home.path,
    refreshListenable: GoRouterRefreshStream(
      ref.read(authRepoProvider.notifier).authStateChanges,
    ),
    routes: [
      ShellRoute(
        builder: (context, state, child) => AuthShell(child: child),
        routes: [
          GoRoute(
            path: Routes.login.path,
            name: Routes.login.name,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: Login(),
            ),
          ),
          GoRoute(
            path: Routes.register.path,
            name: Routes.register.name,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: Register(),
            ),
          ),
          GoRoute(
            path: Routes.forgotPassword.path,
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
            path: Routes.home.path,
            name: Routes.home.name,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: Home(),
            ),
          ),
          GoRoute(
            path: Routes.profile.path,
            name: Routes.profile.name,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: Profile(),
            ),
          ),
          GoRoute(
            path: Routes.plansDetail.path,
            name: Routes.plansDetail.name,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: PlansDetail(),
            ),
          ),
          GoRoute(
            path: Routes.testScreen.path,
            name: Routes.testScreen.name,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: PlanManagementScreen(),
            ),
          ),
        ],
      )
    ],
    redirect: (context, state) {
      final token = FirebaseAuth.instance.currentUser?.getIdToken();
      final isAuthPage = state.matchedLocation.startsWith(Routes.login.path) ||
          state.matchedLocation.startsWith(Routes.register.path) ||
          state.matchedLocation.startsWith(
            Routes.forgotPassword.path,
          );
      if (token == null && !isAuthPage) {
        return Routes.login.path;
      }
      if (token != null && isAuthPage) {
        return Routes.home.path;
      }
      return null;
    },
  );
}
