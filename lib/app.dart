import 'package:deckbuddy/routes.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/deck_service.dart';
import 'models/deck_state.dart';
import 'providers/game_card_provider.dart';

class DeckBuddyApp extends StatelessWidget {
  const DeckBuddyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: router,
      theme: ThemeData.dark(useMaterial3: true).copyWith(
        primaryColor: const Color(0xFF66C0F4),
        colorScheme: ColorScheme.dark(
          primary: const Color(0xFF66C0F4),
          secondary: const Color(0xFFC6D4DF),
          surface: const Color(0xFF1B1E23),
        ),
        cardTheme: CardTheme(
          color: Colors.grey[800],
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          surfaceTintColor: Colors.transparent,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          ),
        ),
        textTheme: TextTheme(
          displayLarge: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            height: 1.2,
          ),
          displayMedium: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.grey[400],
            height: 1.4,
          ),
          bodyLarge: TextStyle(
            fontSize: 14,
            color: Colors.grey[400],
            height: 1.4,
          ),
        ),
      ),
      builder:
          (context, child) => MultiProvider(
            providers: [
              ChangeNotifierProvider(
                create:
                    (context) => DeckService(
                      host: 'localhost',
                      port: 22,
                      username: 'user',
                      password: 'password',
                    ),
              ),
              ChangeNotifierProvider(
                create:
                    (context) => DeckState(
                      host: 'localhost',
                      port: 22,
                      username: 'user',
                      password: 'password',
                    ),
              ),
              ChangeNotifierProvider(
                create: (context) => GameCardProvider(),
              ),
            ],
            child: child!,
          ),
    );
  }
}
