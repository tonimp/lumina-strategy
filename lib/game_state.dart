import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameState extends ChangeNotifier {
  // Recursos
  int _credits = 500;
  int _plasma = 50;
  int _alloys = 30;
  int _data = 10;

  // Flota y Estaciones
  int _ships = 2;
  int _unlockedSystems = 3; // Sol, Proxima, Kepler

  // Compras cosméticas / Mecenazgo (Sin anuncios, sin pay-to-win)
  final Set<String> _unlockedSkins = {'default'};
  String _currentSkin = 'default';
  bool _supporterBadge = false;

  // Puntuación / Logros
  int _tradeRoutesCompleted = 0;
  int _anomaliesDiscovered = 0;

  int get credits => _credits;
  int get plasma => _plasma;
  int get alloys => _alloys;
  int get data => _data;
  int get ships => _ships;
  int get unlockedSystems => _unlockedSystems;
  String get currentSkin => _currentSkin;
  bool get supporterBadge => _supporterBadge;
  Set<String> get unlockedSkins => _unlockedSkins;
  int get tradeRoutesCompleted => _tradeRoutesCompleted;
  int get anomaliesDiscovered => _anomaliesDiscovered;

  GameState() {
    loadGame();
  }

  Future<void> loadGame() async {
    final prefs = await SharedPreferences.getInstance();
    _credits = prefs.getInt('credits') ?? 500;
    _plasma = prefs.getInt('plasma') ?? 50;
    _alloys = prefs.getInt('alloys') ?? 30;
    _data = prefs.getInt('data') ?? 10;
    _ships = prefs.getInt('ships') ?? 2;
    _unlockedSystems = prefs.getInt('unlockedSystems') ?? 3;
    _currentSkin = prefs.getString('currentSkin') ?? 'default';
    _supporterBadge = prefs.getBool('supporterBadge') ?? false;
    
    final skinsList = prefs.getStringList('unlockedSkins');
    if (skinsList != null) {
      _unlockedSkins.clear();
      _unlockedSkins.addAll(skinsList);
    }
    
    _tradeRoutesCompleted = prefs.getInt('tradeRoutesCompleted') ?? 0;
    _anomaliesDiscovered = prefs.getInt('anomaliesDiscovered') ?? 0;
    notifyListeners();
  }

  Future<void> saveGame() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('credits', _credits);
    await prefs.setInt('plasma', _plasma);
    await prefs.setInt('alloys', _alloys);
    await prefs.setInt('data', _data);
    await prefs.setInt('ships', _ships);
    await prefs.setInt('unlockedSystems', _unlockedSystems);
    await prefs.setString('currentSkin', _currentSkin);
    await prefs.setBool('supporterBadge', _supporterBadge);
    await prefs.setStringList('unlockedSkins', _unlockedSkins.toList());
    await prefs.setInt('tradeRoutesCompleted', _tradeRoutesCompleted);
    await prefs.setInt('anomaliesDiscovered', _anomaliesDiscovered);
  }

  bool addResources({int c = 0, int p = 0, int a = 0, int d = 0}) {
    _credits += c;
    _plasma += p;
    _alloys += a;
    _data += d;
    saveGame();
    notifyListeners();
    return true;
  }

  bool spendResources({int c = 0, int p = 0, int a = 0, int d = 0}) {
    if (_credits >= c && _plasma >= p && _alloys >= a && _data >= d) {
      _credits -= c;
      _plasma -= p;
      _alloys -= a;
      _data -= d;
      saveGame();
      notifyListeners();
      return true;
    }
    return false;
  }

  void completeTradeRoute(int rewardCredits, int rewardPlasma) {
    _credits += rewardCredits;
    _plasma += rewardPlasma;
    _tradeRoutesCompleted++;
    saveGame();
    notifyListeners();
  }

  void discoverAnomaly(int rewardData, int rewardCredits) {
    _data += rewardData;
    _credits += rewardCredits;
    _anomaliesDiscovered++;
    saveGame();
    notifyListeners();
  }

  void buyShip() {
    final cost = 200 + (_ships * 75);
    if (spendResources(c: cost, a: 15)) {
      _ships++;
      saveGame();
      notifyListeners();
    }
  }

  void unlockSystem() {
    final costPlasma = 40 * _unlockedSystems;
    final costCredits = 300 * _unlockedSystems;
    if (spendResources(c: costCredits, p: costPlasma)) {
      _unlockedSystems++;
      saveGame();
      notifyListeners();
    }
  }

  // Compras de Mecenazgo / Cosméticas (In-App Purchases simuladas localmente con total transparencia)
  bool buySkin(String skinName, int cost) {
    if (_unlockedSkins.contains(skinName)) {
      _currentSkin = skinName;
      saveGame();
      notifyListeners();
      return true;
    }
    if (spendResources(c: cost)) {
      _unlockedSkins.add(skinName);
      _currentSkin = skinName;
      saveGame();
      notifyListeners();
      return true;
    }
    return false;
  }

  void buySupporterPack() {
    _supporterBadge = true;
    _credits += 2500;
    _plasma += 300;
    _alloys += 200;
    _data += 100;
    _unlockedSkins.addAll({'neon_gold', 'nebula_purple', 'deep_void'});
    saveGame();
    notifyListeners();
  }
}
