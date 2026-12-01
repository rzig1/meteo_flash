// Diapo 07 · Mise en page : Row + Expanded + Padding.
import 'package:flutter/material.dart';

import '../models/meteo.dart';
import '../theme.dart';

// ÉTAPE 5 : une ligne « Mar  ☀  25° / 16° » (maquette diapo 01).
/// Prévision d'un jour, sur fond bleu.
class LignePrevision extends StatelessWidget {
  final Prevision prevision;

  const LignePrevision({super.key, required this.prevision});

  @override
  Widget build(BuildContext context) {
    const blanc = TextStyle(
      color: Colors.white,
      fontSize: 16,
      fontWeight: FontWeight.w600,
    );

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          // Expanded : chaque colonne prend sa part de l'espace restant.
          Expanded(child: Text(jourAbrege(prevision.jour), style: blanc)),
          Expanded(
            child: Icon(
              iconeMeteo(prevision.code),
              color: couleurIcone(prevision.code, surFondBleu: true),
            ),
          ),
          Expanded(
            child: Text(
              '${prevision.max.round()}° / ${prevision.min.round()}°',
              textAlign: TextAlign.right,
              style: blanc,
            ),
          ),
        ],
      ),
    );
  }
}
