// ÉTAPE 2 : tests unitaires de Meteo.fromJson (aucun appel réseau).
// ÉTAPE 6 : tests de Favoris et de CarteVille.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meteo_flash/models/favoris.dart';
import 'package:meteo_flash/models/meteo.dart';
import 'package:meteo_flash/widgets/carte_ville.dart';

void main() {
  group('Meteo.fromJson', () {
    test('lit la réponse d\'exemple (nombres décimaux)', () {
      final json = <String, dynamic>{
        'current': {
          'time': '2026-11-23T20:00',
          'temperature_2m': 17.4,
          'apparent_temperature': 16.1,
          'weather_code': 0,
          'wind_speed_10m': 12.3,
        },
        'daily': {
          'time': ['2026-11-23', '2026-11-24', '2026-11-25', '2026-11-26'],
          'weather_code': [0, 2, 61, 3],
          'temperature_2m_max': [21.0, 20.1, 17.8, 18.5],
          'temperature_2m_min': [12.2, 13.0, 11.6, 10.9],
        },
      };

      final meteo = Meteo.fromJson(json);

      expect(meteo.temperature, 17.4);
      expect(meteo.ressenti, 16.1);
      expect(meteo.vent, 12.3);
      expect(meteo.code, 0);
      expect(meteo.previsions.length, 4);
      expect(meteo.previsions[2].code, 61);
      expect(meteo.previsions[1].jour, DateTime(2026, 11, 24));
    });

    test('accepte des nombres entiers', () {
      final json = <String, dynamic>{
        'current': {
          'temperature_2m': 24,
          'apparent_temperature': 25,
          'weather_code': 3,
          'wind_speed_10m': 10,
        },
        'daily': {
          'time': ['2026-11-23'],
          'weather_code': [3],
          'temperature_2m_max': [26],
          'temperature_2m_min': [15],
        },
      };

      final meteo = Meteo.fromJson(json);

      expect(meteo.temperature, 24.0);
      expect(meteo.previsions.first.max, 26.0);
      expect(meteo.previsions.first.min, 15.0);
    });
  });

  test('descriptionMeteo traduit les codes WMO', () {
    expect(descriptionMeteo(0), 'Ensoleillé');
    expect(descriptionMeteo(3), 'Couvert');
    expect(descriptionMeteo(61), 'Pluie');
    expect(descriptionMeteo(95), 'Orage');
  });

  test('jourAbrege donne le jour en français', () {
    expect(jourAbrege(DateTime(2026, 11, 24)), 'Mar');
  });

  test('Favoris.basculer ajoute puis retire et prévient les widgets', () {
    final favoris = Favoris();
    var notifications = 0;
    favoris.addListener(() => notifications++);

    favoris.basculer('Tunis');
    expect(favoris.contient('Tunis'), isTrue);
    expect(favoris.villes, ['Tunis']);

    favoris.basculer('Tunis');
    expect(favoris.contient('Tunis'), isFalse);
    expect(notifications, 2);
  });

  testWidgets('CarteVille affiche le nom, la température et l\'étoile',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: CarteVille(
            nom: 'Tunis',
            temperature: TexteTemperature(24.4),
            estFavori: true,
          ),
        ),
      ),
    );

    expect(find.text('Tunis'), findsOneWidget);
    expect(find.text('24°'), findsOneWidget);
    expect(find.byIcon(Icons.star), findsOneWidget);
  });
}
