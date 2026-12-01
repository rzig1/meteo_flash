// Diapo 06 · Widgets : un StatelessWidget affiche ce qu'on lui donne.
// Diapo 08 · Anatomie : une ligne de la liste « Mes villes » (ListTile).
import 'package:flutter/material.dart';

import '../theme.dart';

// ÉTAPE 1 : la carte d'une ville (d'abord avec des données en dur).
/// Une ligne de l'accueil : icône, nom, étoile et température.
/// Même donnée en entrée = même affichage : aucun état ici.
class CarteVille extends StatelessWidget {
  final String nom;
  final IconData icone;
  final Color couleurIcone;

  /// La partie droite : « 24° », un petit spinner ou une icône d'erreur.
  final Widget temperature;
  final bool estFavori;
  final VoidCallback? onTap;

  const CarteVille({
    super.key,
    required this.nom,
    required this.temperature,
    this.icone = Icons.wb_sunny,
    this.couleurIcone = orangeSoleil,
    this.estFavori = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Padding : la marge entre deux cartes (diapo 07).
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ListTile(
        // Le fond arrondi bleu clair des maquettes.
        tileColor: estFavori ? fondCarteActive : fondCarte,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: Icon(icone, color: couleurIcone),
        title: Text(
          nom,
          style: const TextStyle(
            color: encre,
            fontWeight: FontWeight.bold,
            fontSize: 17,
          ),
        ),
        // Row : l'étoile (si favori) puis la température, alignées en largeur.
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (estFavori) const Icon(Icons.star, color: Colors.amber),
            const SizedBox(width: 8),
            temperature,
          ],
        ),
        onTap: onTap,
      ),
    );
  }
}

/// Le texte « 24° » en bleu et en gras, comme sur la diapo 08.
class TexteTemperature extends StatelessWidget {
  final double valeur;

  const TexteTemperature(this.valeur, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      '${valeur.round()}°',
      style: const TextStyle(
        color: bleuFlutter,
        fontWeight: FontWeight.bold,
        fontSize: 20,
      ),
    );
  }
}
