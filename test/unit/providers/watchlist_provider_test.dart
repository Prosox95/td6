import 'package:flutter_test/flutter_test.dart';
import 'package:serie_liste/providers/watchlist_provider.dart';
import 'package:serie_liste/services/watchlist_database_service.dart';
import 'package:serie_liste/models/watchlist_item.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import '../../helpers/test_data.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  group('WatchlistProvider', () {
    late WatchlistProvider provider;
    late WatchlistDatabaseService dbService;

    setUp(() async {
      dbService = WatchlistDatabaseService(databasePath: inMemoryDatabasePath);
      provider = WatchlistProvider(dbService: dbService);

      // CRUCIAL : On attend que le chargement initial du constructeur soit fini
      while (provider.isLoading) {
        await Future.delayed(const Duration(milliseconds: 10));
      }
    });

    test('Ajout à la watchlist et notification', () async {
      var notified = false;
      provider.addListener(() => notified = true);

      await provider.ajouterASerie(testSerie1);

      expect(provider.itemCount, 1);
      expect(provider.estDansWatchlist(1), isTrue);
      expect(notified, isTrue);
    });

    test('Changer le statut', () async {
      // On attend aussi ici par sécurité
      while (provider.isLoading) {
        await Future.delayed(const Duration(milliseconds: 10));
      }

      await provider.ajouterASerie(testSerie1);
      await provider.changerStatut(1, StatutVisionnage.enCours);

      expect(provider.getStatut(1), StatutVisionnage.enCours);
    });
  });
}
