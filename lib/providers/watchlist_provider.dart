import 'package:flutter/material.dart';
import '../models/serie.dart';
import '../models/watchlist_item.dart';
import '../services/watchlist_database_service.dart';

class WatchlistProvider with ChangeNotifier {
  final WatchlistDatabaseService _dbService;
  List<WatchlistItem> _items = [];
  bool _isLoading = false;

  List<WatchlistItem> get items => _items;
  bool get isLoading => _isLoading;
  int get itemCount => _items.length;

  /// Constructeur avec injection de service pour la testabilité.
  WatchlistProvider({WatchlistDatabaseService? dbService})
    : _dbService = dbService ?? WatchlistDatabaseService() {
    _chargerWatchlist();
  }

  /// Récupère les données depuis SQLite.
  Future<void> _chargerWatchlist() async {
    _isLoading = true;
    notifyListeners();
    try {
      _items = await _dbService.getWatchlist();
    } catch (e) {
      _items = []; // En cas d'erreur, on repart sur une liste vide.
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Ajoute une série à la watchlist si elle n'y est pas déjà.
  Future<void> ajouterASerie(Serie serie) async {
    if (_items.any((i) => i.serie.id == serie.id)) return;
    _items.add(WatchlistItem(serie: serie));
    await _dbService.saveWatchlist(_items);
    notifyListeners();
  }

  /// Supprime une série de la watchlist par son ID.
  Future<void> retirerSerie(int serieId) async {
    _items.removeWhere((i) => i.serie.id == serieId);
    await _dbService.saveWatchlist(_items);
    notifyListeners();
  }

  /// Met à jour le statut de visionnage d'une série.
  Future<void> changerStatut(int serieId, StatutVisionnage statut) async {
    final index = _items.indexWhere((i) => i.serie.id == serieId);
    if (index >= 0) {
      _items[index].statut = statut;
      await _dbService.saveWatchlist(_items);
      notifyListeners();
    }
  }

  /// Utilitaires pour l'interface
  bool estDansWatchlist(int serieId) =>
      _items.any((i) => i.serie.id == serieId);

  StatutVisionnage? getStatut(int serieId) {
    final index = _items.indexWhere((i) => i.serie.id == serieId);
    return index >= 0 ? _items[index].statut : null;
  }
}
