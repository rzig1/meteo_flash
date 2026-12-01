// Diapo 06 · Widgets : un StatelessWidget (il ne fait qu'afficher).
// Diapo 07 · Mise en page : Container > Column > [Text, Row[Icon, Text], Text].
import 'package:flutter/material.dart';

import '../models/meteo.dart';
import '../models/ville.dart';
import '../theme.dart';

// ÉTAPE 4 : le grand bloc « 24° » de l'écran détail (maquette diapo 01).
/// Carte qui résume la météo actuelle d'une ville.
class CarteMeteo extends StatelessWidget {
  final Ville ville;
  final Meteo meteo;

  const CarteMeteo({super.key, required this.ville, required this.meteo});

  @override
  Widget build(BuildContext context) {
    // Container : la boîte bleue.
    return Container(
      padding: const EdgeInsets.all(20),
      color: bleuFlutter,
      // Column : empile en hauteur.
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1) Text : la ville. pays ?? 'Inconnu' = valeur de secours (diapo 05).
          _Pastille(texte: '${ville.nom} · ${ville.pays ?? 'Inconnu'}'),
          const SizedBox(height: 16),
          // 2) Row : aligne en largeur la grande icône et « 24° ».
          Row(
            children: [
              Icon(
                iconeMeteo(meteo.code),
                size: 72,
                color: couleurIcone(meteo.code, surFondBleu: true),
              ),
              const SizedBox(width: 16),
              Text(
                '${meteo.temperature.round()}°',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 80,
                  fontWeight: FontWeight.bold,
                  height: 1,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // 3) Text : « Ensoleillé · ressenti 26° »
          Text(
            '${descriptionMeteo(meteo.code)} · '
            'ressenti ${meteo.ressenti.round()}°',
            style: const TextStyle(color: Colors.white, fontSize: 17),
          ),
          const SizedBox(height: 4),
          Text(
            'Vent ${meteo.vent.round()} km/h',
            style: const TextStyle(color: Colors.white70, fontSize: 15),
          ),
        ],
      ),
    );
  }
}

/// La petite pastille « 📍 Tunis · Tunisie » de la maquette.
class _Pastille extends StatelessWidget {
  final String texte;

  const _Pastille({required this.texte});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.place_outlined, color: Colors.white, size: 18),
          const SizedBox(width: 6),
          Text(
            texte,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
