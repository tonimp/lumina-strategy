import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'game_state.dart';
import 'screens/stellar_map_screen.dart';
import 'screens/fleet_management_screen.dart';
import 'screens/supporter_store_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => GameState(),
      child: const StellaCartographerApp(),
    ),
  );
}

class StellaCartographerApp extends StatelessWidget {
  const StellaCartographerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stella Cartographer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.cyan,
        scaffoldBackgroundColor: const Color(0xFF070B19),
        fontFamily: 'sans-serif',
      ),
      home: const MainGameScreen(),
    );
  }
}

class MainGameScreen extends StatelessWidget {
  const MainGameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final gameState = Provider.of<GameState>(context);

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70),
        child: AppBar(
          backgroundColor: const Color(0xFF0B132B),
          elevation: 4,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildResourceBadge(Icons.monetization_on, '${gameState.credits}', Colors.amber),
              _buildResourceBadge(Icons.bolt, '${gameState.plasma}', Colors.cyanAccent),
              _buildResourceBadge(Icons.settings, '${gameState.alloys}', Colors.orangeAccent),
              _buildResourceBadge(Icons.radar, '${gameState.data}', Colors.blueAccent),
            ],
          ),
        ),
      ),
      body: const StellarMapScreen(),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF0B132B),
        selectedItemColor: Colors.cyanAccent,
        unselectedItemColor: Colors.white60,
        currentIndex: 0,
        onTap: (index) {
          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const FleetManagementScreen()),
            );
          } else if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SupporterStoreScreen()),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.map),
            label: 'Mapa Estelar',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.rocket_launch),
            label: 'Flota',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.store),
            label: 'Boutique / VIP',
          ),
        ],
      ),
    );
  }

  Widget _buildResourceBadge(IconData icon, String value, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 18),
        const SizedBox(width: 4),
        Text(
          value,
          style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
