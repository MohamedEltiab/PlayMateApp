import 'package:flutter/material.dart';

import '../core/app_state.dart';
import 'chat_screen.dart';
import 'home_screen.dart';
import 'notifications_screen.dart';
import 'profile_screen.dart';
import 'search_screen.dart';

/// Shows the screen of the selected bottom tab.
class MainShell extends StatelessWidget {
  const MainShell({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: appState,
        builder: (context, _) => PopScope(
          canPop: appState.tab == 0,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) appState.openTab(0);
          },
          // Not const: each tab has to rebuild when the state changes.
          child: switch (appState.tab) {
            // ignore: prefer_const_constructors
            0 => HomeScreen(),
            // ignore: prefer_const_constructors
            1 => SearchScreen(),
            2 => const NotificationsScreen(),
            3 => const ChatScreen(),
            // ignore: prefer_const_constructors
            _ => ProfileScreen(),
          },
        ),
      );
}
