// Diapo 12 · Gestion d'état : Provider + ChangeNotifier + notifyListeners().
import 'package:flutter/foundation.dart';

// ÉTAPE 6 : l'état partagé des favoris.
/// Liste des villes favorites, partagée entre AccueilPage et DetailPage.
/// Exercice : la sauvegarder sur le disque avec shared_preferences.
class Favoris extends ChangeNotifier {
  // Privé (le « _ ») : on ne le modifie que via basculer().
  final Set<String> _villes = {};

  /// Les noms des villes favorites (lecture seule).
  /// Utilisé comme dans la diapo : `context.watch<Favoris>().villes`
  List<String> get villes => List.unmodifiable(_villes);

  /// Vrai si la ville est en favori.
  bool contient(String nom) => _villes.contains(nom);

  /// Ajoute la ville si elle n'y est pas, sinon la retire.
  void basculer(String nom) {
    if (!_villes.remove(nom)) {
      _villes.add(nom);
    }
    // Prévient tous les widgets qui font context.watch<Favoris>().
    notifyListeners();
  }
}
