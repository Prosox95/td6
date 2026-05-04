import 'serie.dart';

enum StatutVisionnage {
  avoir,
  enCours,
  vu;

  String get label => this == StatutVisionnage.avoir
      ? 'À voir'
      : this == StatutVisionnage.enCours
      ? 'En cours'
      : 'Vu';
  static StatutVisionnage fromString(String s) => StatutVisionnage.values
      .firstWhere((e) => e.name == s, orElse: () => StatutVisionnage.avoir);
}

class WatchlistItem {
  final Serie serie;
  StatutVisionnage statut;
  WatchlistItem({required this.serie, this.statut = StatutVisionnage.avoir});
  Map<String, dynamic> toJson() => {
    'serie': serie.toJson(),
    'statut': statut.name,
  };
  factory WatchlistItem.fromJson(Map<String, dynamic> json) => WatchlistItem(
    serie: Serie.fromJson(json['serie']),
    statut: StatutVisionnage.fromString(json['statut'] ?? 'avoir'),
  );
}
