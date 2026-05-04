import 'package:flutter/material.dart';
import '../models/serie.dart';
import '../services/serie_api_service.dart';

class SerieProvider with ChangeNotifier {
  final SerieApiService _apiService;
  List<Serie> _series = [];
  bool _isLoading = false;
  String? _error;

  List<Serie> get series => _series;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Injection du service API. Par défaut, utilise le service réel.
  SerieProvider({SerieApiService? apiService})
    : _apiService = apiService ?? SerieApiService();

  /// Récupère la liste des séries.
  Future<void> fetchSeries() async {
    _isLoading = true;
    _error = null;
    // On ne notifie pas ici pour éviter des rebuilds inutiles si c'est trop rapide.

    try {
      _series = await _apiService.fetchSeries();
    } catch (e) {
      _error = 'Impossible de charger les séries.';
      // Fallback : on affiche les données de secours en cas d'erreur réseau.
      _series = _apiService.getMockSeries();
    } finally {
      _isLoading = false;
      notifyListeners(); // On prévient l'UI que tout est prêt.
    }
  }

  /// Récupère les détails d'une série spécifique par son ID.
  Future<Serie> fetchSerieById(int id) async {
    return _apiService.fetchSerieById(id);
  }
}
