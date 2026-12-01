// Diapo 08 · Anatomie d'un écran : Scaffold, AppBar, ListView, ListTile, FAB.
// Diapo 10 · Navigation : Navigator.push vers DetailPage.
// Diapo 12 · Gestion d'état : context.watch<Favoris>().villes
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/favoris.dart';
import '../models/ville.dart';
import '../services/meteo_service.dart';
import '../widgets/dialogue_ajout.dart';
import '../widgets/ligne_ville.dart';
import 'detail_page.dart';

// ÉTAPE 1 : l'écran d'accueil « Mes villes ».
/// Liste des villes. Stateful, car la liste peut grandir (ÉTAPE 7).
class AccueilPage extends StatefulWidget {
  const AccueilPage({super.key});

  @override
  State<AccueilPage> createState() => _AccueilPageState();
}

class _AccueilPageState extends State<AccueilPage> {
  // Copie modifiable de la liste const de départ.
  final List<Ville> villes = List.of(villesDeDepart);

  // ÉTAPE 4 : clic sur une ville → push (empiler) l'écran détail.
  void ouvrirDetail(Ville ville) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DetailPage(ville: ville)),
    );
  }

  // ÉTAPE 7 : dialogue d'ajout puis recherche par l'API de géocodage.
  Future<void> ajouter() async {
    final nom = await showDialog<String>(
      context: context,
      builder: (_) => const DialogueAjout(),
    );
    if (nom == null) return; // « Annuler »

    Ville? ville;
    try {
      ville = await chercherVille(nom);
    } catch (_) {
      ville = null; // pas de réseau : même message
    }
    // Après un await, l'écran a pu être fermé : on vérifie.
    if (!mounted) return;

    if (ville == null) {
      afficherMessage('Ville introuvable');
      return;
    }
    final trouvee = ville;
    if (villes.any((v) => v.nom == trouvee.nom)) {
      afficherMessage('${trouvee.nom} est déjà dans la liste');
      return;
    }
    setState(() {
      villes.add(trouvee); // build() est relancé
    });
  }

  /// Petit message en bas de l'écran.
  void afficherMessage(String texte) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(texte)));
  }

  @override
  Widget build(BuildContext context) {
    // ÉTAPE 6 : watch → l'accueil se reconstruit quand les favoris changent.
    final favoris = context.watch<Favoris>().villes;
    // Les favoris d'abord, puis les autres villes.
    final villesTriees = [
      ...villes.where((v) => favoris.contains(v.nom)),
      ...villes.where((v) => !favoris.contains(v.nom)),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Mes villes')),
      body: ListView.builder(
        padding: const EdgeInsets.only(top: 10, bottom: 96),
        itemCount: villesTriees.length,
        itemBuilder: (context, index) {
          final ville = villesTriees[index];
          return LigneVille(
            // La clé garde l'état (le Future) attaché à la bonne ville
            // quand l'ordre change.
            key: ValueKey(ville.nom),
            ville: ville,
            estFavori: favoris.contains(ville.nom),
            onTap: () => ouvrirDetail(ville),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: ajouter, // ÉTAPE 7
        tooltip: 'Ajouter une ville',
        child: const Icon(Icons.add, size: 30),
      ),
    );
  }
}
