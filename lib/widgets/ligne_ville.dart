// Diapo 09 · Cycle de vie : le Future est créé UNE fois dans initState.
// Diapo 11 · Données distantes : FutureBuilder (waiting / hasError / hasData).
import 'package:flutter/material.dart';

import '../models/meteo.dart';
import '../models/ville.dart';
import '../services/meteo_service.dart';
import '../theme.dart';
import 'carte_ville.dart';

// ÉTAPE 3 : une CarteVille qui affiche la vraie température.
/// Stateful car elle garde le Future de sa requête réseau.
class LigneVille extends StatefulWidget {
  final Ville ville;
  final bool estFavori;
  final VoidCallback onTap;

  const LigneVille({
    super.key,
    required this.ville,
    required this.estFavori,
    required this.onTap,
  });

  @override
  State<LigneVille> createState() => _LigneVilleState();
}

class _LigneVilleState extends State<LigneVille> {
  late Future<Meteo> futureMeteo;

  @override
  void initState() {
    super.initState();
    // Jamais dans build() : sinon une requête à chaque redessin !
    futureMeteo = fetchMeteo(widget.ville);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Meteo>(
      future: futureMeteo, // créé dans initState
      builder: (context, snap) {
        final meteo = snap.data; // null tant que rien n'est arrivé
        return CarteVille(
          nom: widget.ville.nom,
          icone: meteo != null ? iconeMeteo(meteo.code) : Icons.wb_sunny,
          couleurIcone: meteo != null ? couleurIcone(meteo.code) : orangeSoleil,
          estFavori: widget.estFavori,
          onTap: widget.onTap,
          temperature: _temperature(snap),
        );
      },
    );
  }

  /// Les trois états du FutureBuilder (diapo 11).
  Widget _temperature(AsyncSnapshot<Meteo> snap) {
    if (snap.hasError) {
      return const Icon(Icons.error_outline, color: Colors.red); // hasError
    }
    if (!snap.hasData) {
      return const SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(strokeWidth: 2), // waiting
      );
    }
    return TexteTemperature(snap.data!.temperature); // hasData
  }
}
