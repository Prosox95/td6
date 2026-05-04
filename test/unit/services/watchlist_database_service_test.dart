import 'package:flutter_test/flutter_test.dart';
import 'package:serie_liste/services/watchlist_database_service.dart';
import 'package:serie_liste/models/watchlist_item.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import '../../helpers/test_data.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  test('Sauvegarde et récupération SQLite', () async {
    final service = WatchlistDatabaseService(
      databasePath: inMemoryDatabasePath,
    );
    final item = WatchlistItem(serie: testSerie1);

    await service.saveWatchlist([item]);
    final list = await service.getWatchlist();

    expect(list.length, 1);
    expect(list[0].serie.nom, 'Breaking Bad');
    await service.close();
  });
}
