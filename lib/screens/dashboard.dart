import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/dashboard_widgets.dart';
import '../widgets/action_bar.dart';
import '../providers/game_card_provider.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: GridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 1.0,
                  children: [
                    BatteryCard(
                      percentage: 75,
                      timeRemaining: '2 h 30 m',
                    ),
                    TemperatureCard(
                      cpuTemp: 65,
                      gpuTemp: 70,
                    ),
                    StorageCard(
                      internalUsage: 50,
                      sdUsage: 30,
                    ),
                    NetworkCard(
                      isConnected: true,
                      ssid: 'Steam Deck',
                      downloadSpeed: 100,
                      uploadSpeed: 50,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Consumer<GameCardProvider>(
              builder: (context, gameCardProvider, child) {
                if (!gameCardProvider.isGameCardVisible) {
                  return const SizedBox.shrink();
                }
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: SizedBox(
                    height: 120,
                    child: CurrentGameCard(
                      gameTitle: 'Cyberpunk 2077',
                      thumbnailUrl: 'https://via.placeholder.com/300x200/000000/FFFFFF?text=Cyberpunk+2077',
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            const ActionBar(),
          ],
        ),
      ),
    );
  }
}
