// Diapo 05 · Dart : final, constructeur const, null safety (String?).

// ÉTAPE 2 : le modèle Ville.
/// Une ville avec son nom, ses coordonnées GPS et (peut-être) son pays.
class Ville {
  final String nom; // jamais null
  final double lat;
  final double lon;
  final String? pays; // le « ? » autorise « vide » (diapo 05)

  // « required » : impossible d'oublier un champ (null safety).
  // pays n'est pas required : il vaut null si on ne le donne pas.
  const Ville({
    required this.nom,
    required this.lat,
    required this.lon,
    this.pays,
  });
}

/// Les 4 villes affichées au démarrage (diapo 08).
const List<Ville> villesDeDepart = [
  Ville(nom: 'Tunis', lat: 36.81, lon: 10.18, pays: 'Tunisie'),
  Ville(nom: 'Sfax', lat: 34.74, lon: 10.76, pays: 'Tunisie'),
  Ville(nom: 'Sousse', lat: 35.83, lon: 10.64, pays: 'Tunisie'),
  Ville(nom: 'Bizerte', lat: 37.27, lon: 9.87, pays: 'Tunisie'),
];
