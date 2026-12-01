// Diapo 01 & 08 · Les couleurs des maquettes de la présentation.
import 'package:flutter/material.dart';

// ÉTAPE 1 : la palette de MétéoFlash, reprise des diapos.
/// Bleu Flutter : AppBar, écran détail, températures, bouton +.
const Color bleuFlutter = Color(0xFF0175C2);

/// Texte principal (noms de villes).
const Color encre = Color(0xFF0F172A);

/// Fond des cartes de la liste (diapo 08).
const Color fondCarte = Color(0xFFEFF4FA);

/// Fond de la carte « favorite » (première ligne surlignée).
const Color fondCarteActive = Color(0xFFE1EEFA);

/// Soleil orange sur fond clair, jaune sur fond bleu (diapo 01).
const Color orangeSoleil = Color(0xFFE8860C);
const Color jauneSoleil = Color(0xFFFFD970);

/// Le thème Material 3 de l'app.
/// Hot reload : changez [bleuFlutter] ci-dessus puis appuyez sur r !
ThemeData themeMeteo() {
  // Le thème de base : Material 3 + nos couleurs.
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: bleuFlutter,
      primary: bleuFlutter, // garde exactement le bleu des diapos
    ),
  );
  // copyWith : on garde tout, sauf ce qu'on précise.
  return base.copyWith(
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: AppBarTheme(
      backgroundColor: bleuFlutter,
      foregroundColor: Colors.white,
      titleTextStyle: base.textTheme.titleLarge!.copyWith(
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: bleuFlutter,
      foregroundColor: Colors.white,
      shape: CircleBorder(),
    ),
  );
}

/// Couleur d'une icône météo : soleil orange (ou jaune sur fond bleu),
/// autres temps en gris-bleu (ou blanc sur fond bleu).
Color couleurIcone(int code, {bool surFondBleu = false}) {
  final soleil = code == 0; // 0 = ciel dégagé
  if (surFondBleu) return soleil ? jauneSoleil : Colors.white;
  return soleil ? orangeSoleil : const Color(0xFF64748B);
}
