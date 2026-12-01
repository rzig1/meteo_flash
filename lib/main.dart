// Diapo 13 · En pratique : main, runApp, MaterialApp.
// Diapo 12 · Gestion d'état : ChangeNotifierProvider rend Favoris accessible partout.
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'models/favoris.dart';
import 'screens/accueil_page.dart';
import 'theme.dart';

// ÉTAPE 1 : point d'entrée. main() lance l'arbre de widgets de l'app.
void main() {
  runApp(
    // ÉTAPE 6 : on place Favoris au-dessus de toute l'app,
    // ainsi AccueilPage ET DetailPage lisent le même objet.
    ChangeNotifierProvider(
      create: (_) => Favoris(),
      child: const MeteoApp(),
    ),
  );
}

/// Widget racine : main() → runApp() → MaterialApp → AccueilPage (diapo 13).
class MeteoApp extends StatelessWidget {
  const MeteoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MétéoFlash',
      debugShowCheckedModeBanner: false, // pas de bannière « DEBUG »
      theme: themeMeteo(), // ÉTAPE 1 : couleurs des diapos (lib/theme.dart)
      home: const AccueilPage(),
    );
  }
}
