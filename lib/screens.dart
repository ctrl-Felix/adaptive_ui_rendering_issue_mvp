import 'package:adaptive_platform_ui/adaptive_platform_ui.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

const SHOW_APPBAR_AND_FIX_PROBLEM = true;

class ScreenWrapper extends StatefulWidget {
  final StatefulNavigationShell navigationShell;
  const ScreenWrapper({super.key, required this.navigationShell});

  @override
  State<ScreenWrapper> createState() => _ScreenWrapperState();
}

class _ScreenWrapperState extends State<ScreenWrapper> {
  void _handleNavbarTap(int index) {
    widget.navigationShell.goBranch(index);
  }

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      appBar: SHOW_APPBAR_AND_FIX_PROBLEM
          ? AdaptiveAppBar(title: "Settings")
          : null,
      bottomNavigationBar: AdaptiveBottomNavigationBar(
        selectedIndex: widget.navigationShell.currentIndex,
        onTap: _handleNavbarTap,
        items: [
          AdaptiveNavigationDestination(icon: 'house.fill', label: 'Home'),
          AdaptiveNavigationDestination(icon: 'gear', label: 'Settings'),
        ],
      ),
      body: widget.navigationShell,
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      body: ListView(
        children: [
          const SizedBox(height: 100),
          const AdaptiveCard(
            child: SizedBox(
              height: 100,
              child: Text(
                "If the appbar is showing then the navigation will work. If no Appbar is showing then UiKit widgets like SegmentedControl will hide 'normal' widgets that are below.",
              ),
            ),
          ),
          const SizedBox(height: 8),
          AdaptiveButton(
            onPressed: () {
              context.push("/problem");
            },
            label: "Navigate",
          ),
        ],
      ),
    );
  }
}

class ProblematicScreen extends StatelessWidget {
  const ProblematicScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      appBar: AdaptiveAppBar(title: "Test"),
      body: ListView(
        children: [
          const SizedBox(height: 64),
          const AdaptiveCard(
            child: SizedBox(height: 100, child: Text("Not Hidden")),
          ),
          const SizedBox(height: 8),
          AdaptiveSegmentedControl(
            labels: const ["Label 1", "Label 2"],
            selectedIndex: 0,
            onValueChanged: (int value) {},
          ),
          const SizedBox(height: 8),
          const AdaptiveCard(
            child: SizedBox(height: 100, child: Text("This one is hidden")),
          ),
          const SizedBox(height: 8),
          AdaptiveButton(
            onPressed: () {
              context.push("/problem");
            },
            label: "navigate Again",
          ),
          const SizedBox(height: 8),
          const AdaptiveCard(
            child: SizedBox(height: 100, child: Text("This one is hidden")),
          ),
        ],
      ),
    );
  }
}
