import 'package:flutter_test/flutter_test.dart';
import 'package:serie_liste/models/serie.dart';

void main() {
  test('Serie.fromJson doit nettoyer le HTML et mapper les champs', () {
    final json = {
      'id': 1,
      'name': 'Test',
      'summary': '<p><b>Hello</b></p>',
      'genres': ['Action'],
      'status': 'Running',
    };
    final serie = Serie.fromJson(json);

    expect(serie.id, 1);
    expect(serie.nom, 'Test');
    expect(serie.synopsis, 'Hello'); // Vérifie le _stripHtml
    expect(serie.genre, 'Action');
  });
}
