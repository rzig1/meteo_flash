// Diapo 06 · Widgets : l'étoile « favori » (clic → changement → build()).
// Diapo 12 · Gestion d'état : watch pour écouter, read pour agir.
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/favoris.dart';

// ÉTAPE 6 : l'étoile de l'AppBar du détail.
//
// Première version (diapo 06, état LOCAL avec setState) :
//
//   class BoutonFavori extends StatefulWidget { … }
//   class _BoutonFavoriState extends State<BoutonFavori> {
//     bool actif = false;
//     … onPressed: () => setState(() {
//         actif = !actif; // change la donnée, build() est relancé
//       }),
//   }
//
// Problème : l'accueil ne voit pas ce changement. On déplace donc la donnée
// dans Favoris (état PARTAGÉ, diapo 12) et le widget redevient Stateless.

/// Étoile qui ajoute / retire une ville des favoris.
class BoutonFavori extends StatelessWidget {
  final String ville;

  const BoutonFavori({super.key, required this.ville});

  @override
  Widget build(BuildContext context) {
    // watch : ce widget se reconstruit à chaque notifyListeners().
    final actif = context.watch<Favoris>().contient(ville);

    return IconButton(
      tooltip: actif ? 'Retirer des favoris' : 'Ajouter aux favoris',
      icon: Icon(
        actif ? Icons.star : Icons.star_border, // étoile remplie ou vide
        color: actif ? Colors.amber : Colors.white,
      ),
      // read : on agit sans s'abonner (dans un callback).
      onPressed: () => context.read<Favoris>().basculer(ville),
    );
  }
}
