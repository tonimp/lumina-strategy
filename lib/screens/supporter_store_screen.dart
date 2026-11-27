import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../game_state.dart';

class SupporterStoreScreen extends StatelessWidget {
  const SupporterStoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final gameState = Provider.of<GameState>(context);

    return Scaffold(
      backgroundColor: const Color(0xFF070B19),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B132B),
        title: const Text('Boutique Estelar (Apoyo y Cosmética)', style: TextStyle(color: Colors.white, fontSize: 16)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF3A86FF), Color(0xFF8338EC)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '🌟 Juego 100% Sin Anuncios ni Pay-to-Win',
                  style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Stella Cartographer se financia exclusivamente mediante la adquisición opcional de aspectos estéticos y el Paquete de Mecenazgo Estelar. Ninguna compra afecta al equilibrio estratégico.',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text('Paquete de Mecenazgo Definitivo', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1C2541),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.amber, width: 2),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Fundador del Cosmos', style: TextStyle(color: Colors.amberAccent, fontSize: 18, fontWeight: FontWeight.bold)),
                    Text('€4.99', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 8),
                const Text('Incluye: Medalla VIP de Fundador, desbloqueo instantáneo de todos los skins espaciales y +2500 Créditos / +300 Plasma de cortesía para acelerar tu expansión.', style: TextStyle(color: Colors.white70, fontSize: 13)),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    onPressed: gameState.supporterBadge ? null : () {
                      gameState.buySupporterPack();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('¡Gracias por apoyar el desarrollo ético! Paquete activado.'), backgroundColor: Colors.amber),
                      );
                    },
                    child: Text(
                      gameState.supporterBadge ? '¡Ya eres Fundador!' : 'Obtener Paquete de Mecenazgo',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text('Personalización Estética (Skins de Mapa)', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          _buildSkinTile(context, gameState, 'Neon Gold', 'neon_gold', 500, Colors.amberAccent),
          _buildSkinTile(context, gameState, 'Nebula Purple', 'nebula_purple', 500, Colors.purpleAccent),
          _buildSkinTile(context, gameState, 'Deep Void', 'deep_void', 800, Colors.greenAccent),
        ],
      ),
    );
  }

  Widget _buildSkinTile(BuildContext context, GameState gameState, String name, String skinKey, int costCredits, Color accentColor) {
    bool isUnlocked = gameState.unlockedSkins.contains(skinKey);
    bool isSelected = gameState.currentSkin == skinKey;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF0B132B),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: isSelected ? accentColor : Colors.white24, width: isSelected ? 2 : 1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(width: 24, height: 24, decoration: BoxDecoration(shape: BoxShape.circle, color: accentColor)),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 2),
                  Text(isUnlocked ? 'Desbloqueado' : '$costCredits Créditos', style: TextStyle(color: isUnlocked ? Colors.greenAccent : Colors.white70, fontSize: 12)),
                ],
              ),
            ],
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: isSelected ? Colors.grey : (isUnlocked ? accentColor : Colors.cyanAccent),
              foregroundColor: Colors.black,
            ),
            onPressed: isSelected ? null : () {
              bool success = gameState.buySkin(skinKey, costCredits);
              if (success) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Aspecto $name aplicado correctamente.'), backgroundColor: Colors.green),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Créditos insuficientes.'), backgroundColor: Colors.red),
                );
              }
            },
            child: Text(isSelected ? 'Activo' : (isUnlocked ? 'Seleccionar' : 'Comprar')),
          ),
        ],
      ),
    );
  }
}
