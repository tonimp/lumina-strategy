import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../game_state.dart';

class StarSystem {
  final String id;
  final String name;
  final String description;
  final Offset position;
  final int plasmaYield;
  final int alloyYield;

  StarSystem({
    required this.id,
    required this.name,
    required this.description,
    required this.position,
    required this.plasmaYield,
    required this.alloyYield,
  });
}

class StellarMapScreen extends StatefulWidget {
  const StellarMapScreen({super.key});

  @override
  State<StellarMapScreen> createState() => _StellarMapScreenState();
}

class _StellarMapScreenState extends State<StellarMapScreen> {
  String? _selectedSystemId;

  final List<StarSystem> _systems = [
    StarSystem(
      id: 'sol',
      name: 'Sistema Sol (Cuna)',
      description: 'El punto de partida de la humanidad. Comercio estable y base industrial.',
      position: const Offset(100, 150),
      plasmaYield: 10,
      alloyYield: 5,
    ),
    StarSystem(
      id: 'proxima',
      name: 'Próxima Centauri',
      description: 'Rico en plasma estelar y nebulosas magnéticas.',
      position: const Offset(260, 100),
      plasmaYield: 25,
      alloyYield: 10,
    ),
    StarSystem(
      id: 'kepler',
      name: 'Kepler-452',
      description: 'Yacimientos densos de aleaciones pesadas y artefactos antiguos.',
      position: const Offset(200, 320),
      plasmaYield: 15,
      alloyYield: 30,
    ),
    StarSystem(
      id: 'sirius',
      name: 'Sirius Prime',
      description: 'El gran centro de intercambio comercial del sector estelar.',
      position: const Offset(380, 260),
      plasmaYield: 35,
      alloyYield: 25,
    ),
    StarSystem(
      id: 'vega',
      name: 'Vega Nebula',
      description: 'Zona misteriosa con anomalías de datos y alta concentración de energía.',
      position: const Offset(330, 440),
      plasmaYield: 50,
      alloyYield: 40,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final gameState = Provider.of<GameState>(context);

    // Colores según skin
    Color primaryColor = Colors.cyanAccent;
    Color glowColor = Colors.cyan;
    if (gameState.currentSkin == 'neon_gold') {
      primaryColor = Colors.amberAccent;
      glowColor = Colors.amber;
    } else if (gameState.currentSkin == 'nebula_purple') {
      primaryColor = Colors.purpleAccent;
      glowColor = Colors.purple;
    } else if (gameState.currentSkin == 'deep_void') {
      primaryColor = Colors.greenAccent;
      glowColor = Colors.green;
    }

    return Scaffold(
      backgroundColor: const Color(0xFF070B19),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B132B),
        title: Row(
          children: [
            Icon(Icons.public, color: primaryColor),
            const SizedBox(width: 8),
            const Text('Stella Cartographer', style: TextStyle(color: Colors.white, fontSize: 18)),
            if (gameState.supporterBadge) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.amber,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text('VIP', style: TextStyle(color: Colors.black, fontSize: 10, fontWeight: FontWeight.bold)),
              ),
            ],
          ],
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Stack(
        children: [
          // Fondo espacial con estrellas decorativas simuladas
          Positioned.fill(
            child: CustomPaint(
              painter: SpaceMapPainter(unlockedCount: gameState.unlockedSystems, primaryColor: primaryColor),
            ),
          ),
          
          // Mapa de Sistemas Estelares (Nodos interactivos)
          ..._systems.asMap().entries.map((entry) {
            int index = entry.key;
            StarSystem system = entry.value;
            bool isUnlocked = index < gameState.unlockedSystems;

            return Positioned(
              left: system.position.dx,
              top: system.position.dy,
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedSystemId = system.id;
                  });
                },
                child: Column(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isUnlocked ? const Color(0xFF1C2541) : Colors.grey[900],
                        border: Border.all(
                          color: isUnlocked ? primaryColor : Colors.grey,
                          width: _selectedSystemId == system.id ? 3 : 1.5,
                        ),
                        boxShadow: isUnlocked ? [
                          BoxShadow(color: glowColor.withOpacity(0.5), blurRadius: 8, spreadRadius: 2)
                        ] : [],
                      ),
                      child: Icon(
                        isUnlocked ? Icons.star : Icons.lock,
                        color: isUnlocked ? primaryColor : Colors.grey,
                        size: 22,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        system.name.split(' ')[0],
                        style: TextStyle(
                          color: isUnlocked ? Colors.white : Colors.grey,
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),

          // Panel Inferior de Información y Acciones del Sistema Seleccionado
          if (_selectedSystemId != null)
            Positioned(
              left: 16,
              right: 16,
              bottom: 16,
              child: _buildSystemActionCard(context, gameState, primaryColor),
            ),
        ],
      ),
    );
  }

  Widget _buildSystemActionCard(BuildContext context, GameState gameState, Color primaryColor) {
    StarSystem system = _systems.firstWhere((s) => s.id == _selectedSystemId);
    int systemIndex = _systems.indexWhere((s) => s.id == _selectedSystemId);
    bool isUnlocked = systemIndex < gameState.unlockedSystems;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0B132B).withOpacity(0.95),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: primaryColor.withOpacity(0.5), width: 1.5),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.6), blurRadius: 12, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                system.name,
                style: TextStyle(color: primaryColor, fontSize: 16, fontWeight: FontWeight.bold),
              ),
              IconButton(
                icon: const Icon(Icons.close, color: Colors.white70, size: 20),
                onPressed: () => setState(() => _selectedSystemId = null),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            system.description,
            style: const TextStyle(color: Colors.white70, fontSize: 13),
          ),
          const SizedBox(height: 12),
          if (isUnlocked) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildYieldBadge(Icons.bolt, 'Plasma +${system.plasmaYield}', Colors.cyanAccent),
                _buildYieldBadge(Icons.settings, 'Aleación +${system.alloyYield}', Colors.orangeAccent),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                    onPressed: gameState.ships > 0 ? () {
                      gameState.completeTradeRoute(system.plasmaYield * 3, system.plasmaYield);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('¡Ruta comercial completada en ${system.name}! +${system.plasmaYield * 3} Créditos'),
                          duration: const Duration(seconds: 2),
                          backgroundColor: Colors.green[800],
                        ),
                      );
                    } : null,
                    icon: const Icon(Icons.local_shipping, size: 18),
                    label: const Text('Enviar Flota Comercial', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: primaryColor),
                      foregroundColor: primaryColor,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                    onPressed: () {
                      gameState.discoverAnomaly(5, system.alloyYield * 2);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('¡Anomalía explorada en ${system.name}! +5 Datos Estelares'),
                          duration: const Duration(seconds: 2),
                          backgroundColor: Colors.blue[800],
                        ),
                      );
                    },
                    icon: const Icon(Icons.radar, size: 18),
                    label: const Text('Explorar Anomalía'),
                  ),
                ),
              ],
            ),
          ] else ...[
            Center(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  foregroundColor: Colors.black,
                ),
                onPressed: () {
                  gameState.unlockSystem();
                  setState(() {});
                },
                icon: const Icon(Icons.lock_open),
                label: Text('Desbloquear Sistema (${40 * gameState.unlockedSystems} Plasma)'),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildYieldBadge(IconData icon, String label, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 16),
        const SizedBox(width: 4),
        Text(label, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w600)),
      ],
    );
  }
}

class SpaceMapPainter extends CustomPainter {
  final int unlockedCount;
  final Color primaryColor;

  SpaceMapPainter({required this.unlockedCount, required this.primaryColor});

  @override
  void paint(Canvas canvas, Size size) {
    final paintLine = Paint()
      ..color = primaryColor.withOpacity(0.3)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    // Coordenadas fijas de los 5 sistemas
    List<Offset> points = [
      const Offset(122, 172),
      const Offset(282, 122),
      const Offset(222, 342),
      const Offset(402, 282),
      const Offset(352, 462),
    ];

    // Dibujar líneas de ruta estelar entre sistemas adyacentes
    for (int i = 0; i < points.length - 1; i++) {
      if (i < unlockedCount) {
        canvas.drawLine(points[i], points[i + 1], paintLine);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
