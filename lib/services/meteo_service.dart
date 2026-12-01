// Diapo 05 · Dart : async / await, Future.
// Diapo 11 · Données distantes : http.get → JSON → jsonDecode → objet Dart.
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/meteo.dart';
import '../models/ville.dart';

/// Construit l'URL Open-Meteo (gratuite, sans clé) pour une ville.
Uri _urlMeteo(Ville ville) {
  return Uri.https('api.open-meteo.com', '/v1/forecast', {
    'latitude': '${ville.lat}',
    'longitude': '${ville.lon}',
    'current':
        'temperature_2m,apparent_temperature,weather_code,wind_speed_10m',
    'daily': 'weather_code,temperature_2m_max,temperature_2m_min',
    'timezone': 'auto',
    'forecast_days': '4',
  });
}

// ÉTAPE 3 : la version de la diapo 11, qui ne renvoie que la température.
/// Télécharge seulement la température actuelle d'une ville.
Future<double> fetchTemp(Ville ville) async {
  final res = await http.get(_urlMeteo(ville));
  final data = jsonDecode(res.body);
  return (data['current']['temperature_2m'] as num).toDouble();
}

// ÉTAPE 4 : la version complète (température, ressenti, vent, prévisions).
/// Télécharge la météo actuelle et les prévisions d'une ville.
Future<Meteo> fetchMeteo(Ville ville) async {
  // « await » : on attend la réponse sans bloquer l'interface.
  final reponse = await http.get(_urlMeteo(ville));

  // F5 : toute réponse différente de 200 est une erreur.
  if (reponse.statusCode != 200) {
    throw Exception(
        'Impossible de charger la météo (code ${reponse.statusCode}).');
  }

  final json = jsonDecode(reponse.body) as Map<String, dynamic>;
  return Meteo.fromJson(json);
}

// ÉTAPE 7 : recherche d'une ville par son nom (API de géocodage).
/// Renvoie la ville trouvée, ou null si elle est introuvable.
Future<Ville?> chercherVille(String nom) async {
  // Uri.https encode le nom (espaces, accents…) pour nous.
  final uri = Uri.https('geocoding-api.open-meteo.com', '/v1/search', {
    'name': nom,
    'count': '1',
    'language': 'fr',
    'format': 'json',
  });

  final reponse = await http.get(uri);

  if (reponse.statusCode != 200) {
    throw Exception(
        'Impossible de rechercher la ville (code ${reponse.statusCode}).');
  }

  final json = jsonDecode(reponse.body) as Map<String, dynamic>;
  final resultats = json['results'] as List<dynamic>?;

  // Pas de « results » ou liste vide : ville introuvable.
  if (resultats == null || resultats.isEmpty) return null;

  final premier = resultats.first as Map<String, dynamic>;
  return Ville(
    nom: premier['name'] as String,
    lat: (premier['latitude'] as num).toDouble(),
    lon: (premier['longitude'] as num).toDouble(),
    pays: premier['country'] as String?, // peut manquer → null
  );
}
