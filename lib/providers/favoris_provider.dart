import 'package:flutter/material.dart';
import '../models/serie.dart';
import '../services/preferences_service.dart';

class FavorisProvider with ChangeNotifier {
  // Le service est injecté via le constructeur pour permettre le mock pendant les tests.
  final PreferencesService _prefsService;
  List<Serie> _favoris = [];

  List<Serie> get favoris => _favoris;

  FavorisProvider({PreferencesService? prefsService})
    : _prefsService = prefsService ?? PreferencesService() {
    _chargerFavoris(); // On charge les données dès l'initialisation.
  }

  /// Charge les favoris depuis le stockage local.
  Future<void> _chargerFavoris() async {
    _favoris = await _prefsService.getFavoris();
    notifyListeners(); // On prévient l'UI que les données sont là.
  }

  /// Ajoute ou retire une série des favoris.
  Future<void> toggleFavori(Serie serie) async {
    if (_favoris.any((s) => s.id == serie.id)) {
      _favoris.removeWhere((s) => s.id == serie.id);
    } else {
      _favoris.add(serie);
    }
    await _prefsService.saveFavoris(_favoris); // Persistance immédiate.
    notifyListeners();
  }

  /// Vérifie si une série spécifique est dans les favoris.
  bool estFavori(int serieId) => _favoris.any((s) => s.id == serieId);
}
