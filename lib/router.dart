import 'package:adaptive_segment_control_mvp/screens.dart';
import 'package:go_router/go_router.dart';

final router = GoRouter(
  initialLocation: "/",
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return ScreenWrapper(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [GoRoute(path: "/", builder: (c, s) => HomeScreen())],
        ),
        StatefulShellBranch(
          routes: [GoRoute(path: "/settings", builder: (c, s) => HomeScreen())],
        ),
      ],
    ),

    GoRoute(path: "/problem", builder: (c, s) => ProblematicScreen()),
  ],
);
