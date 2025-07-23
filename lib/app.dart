import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:core/core.dart';
import 'package:ilavax/routing/app_route.dart';
import 'package:theme/theme.dart';

class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final GoRouter router = ref.watch(routerProvider);
    final themeMode = ref.watch(themeProvider);

    ref.listen<ThemeMode>(themeProvider, (previous, next) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final Brightness brightness = WidgetsBinding.instance.window.platformBrightness;
        if (next == ThemeMode.light || (next == ThemeMode.system && brightness == Brightness.light)) {
          SystemChrome.setSystemUIOverlayStyle(
            SystemUiOverlayStyle.light.copyWith(
              statusBarColor: Colors.transparent,
              systemNavigationBarColor: Colors.transparent,
              systemNavigationBarContrastEnforced: false,
            ),
          );
        } else {
          SystemChrome.setSystemUIOverlayStyle(
            SystemUiOverlayStyle.dark.copyWith(
              statusBarColor: Colors.transparent,
              systemNavigationBarColor: Colors.transparent,
              systemNavigationBarContrastEnforced: false,
            ),
          );
        }
      });
    });

    return AnimatedSwitcher(
      duration: AppConstants.longAnimationDuration,
      child: AnimatedTheme(
        data: themeMode == ThemeMode.dark ? AppTheme.darkTheme : AppTheme.lightTheme,
        duration: AppConstants.longAnimationDuration,
        curve: Curves.easeInOut,
        child: MaterialApp.router(
          key: ValueKey(themeMode),
          debugShowCheckedModeBanner: false,
          title: AppConstants.appName,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeMode,
          routerConfig: router,
        ),
      ),
    );
  }
}
