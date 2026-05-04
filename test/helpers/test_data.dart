import 'package:serie_liste/models/serie.dart';

const testSerie1 = Serie(
  id: 1,
  nom: 'Breaking Bad',
  synopsis: 'Un prof de chimie...',
  genre: 'Drame',
  statut: 'Ended',
);
const testSerie2 = Serie(
  id: 2,
  nom: 'Stranger Things',
  synopsis: 'Des enfants...',
  genre: 'Sci-Fi',
  statut: 'Running',
);

final mockSeriesJson = [
  {
    'id': 1,
    'name': 'Breaking Bad',
    'summary': '<p>Un prof...</p>',
    'genres': ['Drame'],
    'status': 'Ended',
  },
  {
    'id': 2,
    'name': 'Stranger Things',
    'summary': '<p>Des enfants...</p>',
    'genres': ['Sci-Fi'],
    'status': 'Running',
  },
];
