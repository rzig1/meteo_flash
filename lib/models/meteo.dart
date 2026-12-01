// Diapo 05 · Dart : classes, final, factory, listes.
import 'package:flutter/material.dart';

// ÉTAPE 2 : les modèles Meteo et Prevision, construits depuis le JSON.

/// Prévision d'une journée (max / min).
class Prevision {
  final DateTime jour;
  final int code;
  final double max;
  final double min;

  const Prevision({
    required this.jour,
    required this.code,
    required this.max,
    required this.min,
  });
}

/// Météo actuelle d'une ville + prévisions journalières.
class Meteo {
  final double temperature;
  final double ressenti;
  final double vent; // en km/h
  final int code; // code météo WMO
  final List<Prevision> previsions; // index 0 = aujourd'hui

  const Meteo({
    required this.temperature,
    required this.ressenti,
    required this.vent,
    required this.code,
    required this.previsions,
  });

  /// Construit un objet Meteo à partir de la réponse JSON d'Open-Meteo.
  /// Les nombres peuvent arriver en entier (24) ou en décimal (24.5) :
  /// on lit donc toujours avec (x as num).toDouble().
  factory Meteo.fromJson(Map<String, dynamic> json) {
    final current = json['current'] as Map<String, dynamic>;
    final daily = json['daily'] as Map<String, dynamic>;

    final jours = daily['time'] as List<dynamic>;
    final codes = daily['weather_code'] as List<dynamic>;
    final maxs = daily['temperature_2m_max'] as List<dynamic>;
    final mins = daily['temperature_2m_min'] as List<dynamic>;

    final previsions = <Prevision>[
      for (var i = 0; i < jours.length; i++)
        Prevision(
          jour: DateTime.parse(jours[i] as String),
          code: (codes[i] as num).toInt(),
          max: (maxs[i] as num).toDouble(),
          min: (mins[i] as num).toDouble(),
        ),
    ];

    return Meteo(
      temperature: (current['temperature_2m'] as num).toDouble(),
      ressenti: (current['apparent_temperature'] as num).toDouble(),
      vent: (current['wind_speed_10m'] as num).toDouble(),
      code: (current['weather_code'] as num).toInt(),
      previsions: previsions,
    );
  }
}

/// Traduit un code météo WMO en texte français.
String descriptionMeteo(int code) {
  if (code == 0) return 'Ensoleillé';
  if (code <= 2) return 'Partiellement nuageux';
  if (code == 3) return 'Couvert';
  if (code >= 45 && code <= 48) return 'Brouillard';
  if (code >= 51 && code <= 57) return 'Bruine';
  if (code >= 61 && code <= 67) return 'Pluie';
  if (code >= 71 && code <= 77) return 'Neige';
  if (code >= 80 && code <= 82) return 'Averses';
  if (code >= 95 && code <= 99) return 'Orage';
  return 'Inconnu';
}

/// Choisit une icône Material pour un code météo WMO.
IconData iconeMeteo(int code) {
  if (code == 0) return Icons.wb_sunny;
  if (code <= 3) return Icons.wb_cloudy;
  if (code >= 45 && code <= 48) return Icons.foggy;
  if (code >= 51 && code <= 67) return Icons.water_drop;
  if (code >= 71 && code <= 77) return Icons.ac_unit;
  if (code >= 80 && code <= 82) return Icons.water_drop;
  if (code >= 95 && code <= 99) return Icons.thunderstorm;
  return Icons.wb_cloudy;
}

/// Jour abrégé en français : Lun, Mar, Mer…
String jourAbrege(DateTime jour) {
  const noms = ['Lun', 'Mar', 'Mer', 'Jeu', 'Ven', 'Sam', 'Dim'];
  return noms[jour.weekday - 1]; // weekday : 1 = lundi … 7 = dimanche
}
