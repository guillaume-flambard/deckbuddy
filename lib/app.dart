import 'package:flutter/material.dart';
import 'routes.dart';

class DeckBuddyApp extends StatelessWidget {
  const DeckBuddyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'DeckBuddy',
      theme: ThemeData.dark(useMaterial3: true),
      routerConfig: router,
    );
  }
}
