import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../game_state.dart';

class FleetManagementScreen extends StatelessWidget {
  const FleetManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final gameState = Provider.of<GameState>(context);

    return Scaffold(
      backgroundColor: const Color(0xFF070B19),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B132B),
        title: const Text('Gestión de Flota Estelar', style: TextStyle(color: Colors.white, fontSize: 18)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1C2541),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.cyanAccent.withOpacity(0.3)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Naves Activas en Flota', style: TextStyle(color: Colors.white70, fontSize: 14)),
                      const SizedBox(height: 4),
                      Text('${gameState.ships} Naves Exploradoras', style: const TextStyle(color: Colors.cyanAccent, fontSize: 20, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const Icon(Icons.rocket_launch, color: Colors.cyanAccent, size: 36),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text('Astillero de Construcción', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Expanded(
              child: ListView(
                children: [
                  _buildShipUpgradeCard(
                    context,
                    gameState,
                    title: 'Carguero Estelar Mk.I',
                    description: 'Aumenta la capacidad de comercio y rutas simultáneas.',
                    costCredits: 200 + (gameState.ships * 75),
                    costAlloys: 15,
                    onBuy: () => gameState.buyShip(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShipUpgradeCard(
    BuildContext context,
    GameState gameState, {
    required String title,
    required String description,
    required int costCredits,
    required int costAlloys,
    required VoidCallback onBuy,
  }) {
    bool canAfford = gameState.credits >= costCredits && gameState.alloys >= costAlloys;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0B132B),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(description, style: const TextStyle(color: Colors.white70, fontSize: 13)),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Coste: $costCredits Créditos | $costAlloys Aleaciones', style: TextStyle(color: canAfford ? Colors.amberAccent : Colors.redAccent, fontSize: 12)),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.cyanAccent,
                  foregroundColor: Colors.black,
                ),
                onPressed: canAfford ? () {
                  onBuy();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('¡Nueva nave construida e integrada en la flota!'), backgroundColor: Colors.green),
                  );
                } : null,
                child: const Text('Construir', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
