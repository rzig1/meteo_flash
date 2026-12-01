// Diapo 06 · Widgets : StatefulWidget + setState.
// Diapo 09 · Cycle de vie : initState, build, setState, dispose (+ Timer).
// Diapo 10 · Navigation : la flèche retour fait un Navigator.pop automatique.
// Diapo 11 · Données distantes : FutureBuilder.
import 'dart:async';

import 'package:flutter/material.dart';

import '../models/meteo.dart';
import '../models/ville.dart';
import '../services/meteo_service.dart';
import '../theme.dart';
import '../widgets/bouton_favori.dart';
import '../widgets/carte_meteo.dart';
import '../widgets/ligne_prevision.dart';

// ÉTAPE 4 : l'écran détail, ouvert par Navigator.push depuis l'accueil.
/// Détail de la météo d'une ville (maquettes diapos 01 et 10).
class DetailPage extends StatefulWidget {
  final Ville ville;

  const DetailPage({super.key, required this.ville});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  late Future<Meteo> futureMeteo;
  late Timer timer;

  @override
  void initState() {
    super.initState();
    chargerMeteo(); // 1 fois
    // ÉTAPE 5 : rafraîchissement automatique toutes les 10 minutes.
    timer = Timer.periodic(const Duration(minutes: 10), (_) => recharger());
  }

  @override
  void dispose() {
    timer.cancel(); // ÉTAPE 5 : nettoyer, sinon le Timer tourne encore
    super.dispose();
  }

  /// Lance la requête. Jamais dans build() (diapo 09, pièges classiques).
  void chargerMeteo() {
    futureMeteo = fetchMeteo(widget.ville);
  }

  // ÉTAPE 5 : appelé par le RefreshIndicator, le Timer et « Réessayer ».
  Future<void> recharger() async {
    // setState « ça a changé » → build() est relancé.
    setState(() {
      chargerMeteo();
    });
    try {
      await futureMeteo;
    } catch (_) {
      // L'erreur est déjà affichée par le FutureBuilder.
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bleuFlutter, // écran bleu de la diapo 01
      appBar: AppBar(
        title: Text(widget.ville.nom), // « ← Tunis » (diapo 10)
        actions: [BoutonFavori(ville: widget.ville.nom)], // ÉTAPE 6
      ),
      // ÉTAPE 5 : tirer vers le bas pour recharger.
      body: RefreshIndicator(
        onRefresh: recharger,
        child: FutureBuilder<Meteo>(
          future: futureMeteo, // créé dans initState
          builder: (context, snap) {
            if (snap.connectionState == ConnectionState.waiting &&
                !snap.hasData) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.white),
              );
            }
            if (snap.hasError) return _erreur(snap.error);
            return _contenu(snap.data!);
          },
        ),
      ),
    );
  }

  /// F5 : message d'erreur + bouton « Réessayer ».
  Widget _erreur(Object? erreur) {
    // Un ListView pour que « tirer pour rafraîchir » marche aussi ici.
    return ListView(
      padding: const EdgeInsets.all(32),
      children: [
        const Icon(Icons.cloud_off, size: 64, color: Colors.white),
        const SizedBox(height: 16),
        Text(
          'Oups, la météo n\'a pas pu être chargée.\n$erreur',
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white),
        ),
        const SizedBox(height: 16),
        Center(
          child: FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: bleuFlutter,
            ),
            onPressed: recharger,
            child: const Text('Réessayer'),
          ),
        ),
      ],
    );
  }

  /// La carte « 24° » puis les prévisions des 3 prochains jours.
  Widget _contenu(Meteo meteo) {
    return ListView(
      children: [
        CarteMeteo(ville: widget.ville, meteo: meteo),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Prochains jours',
                style: TextStyle(color: Colors.white70, fontSize: 15),
              ),
              const SizedBox(height: 10),
              // ÉTAPE 5 : le jour 0 est aujourd'hui, on affiche les jours 1 à 3.
              for (final prevision in meteo.previsions.skip(1).take(3))
                LignePrevision(prevision: prevision),
            ],
          ),
        ),
      ],
    );
  }
}
