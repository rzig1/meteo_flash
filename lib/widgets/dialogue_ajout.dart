// Diapo 06 · Widgets : un petit StatefulWidget (le texte saisi change).
// Diapo 10 · Navigation : un dialogue est aussi une page qu'on « pop ».
import 'package:flutter/material.dart';

// ÉTAPE 7 : la boîte de dialogue « Nom de la ville ».
/// Renvoie le nom saisi via Navigator.pop(context, nom).
class DialogueAjout extends StatefulWidget {
  const DialogueAjout({super.key});

  @override
  State<DialogueAjout> createState() => _DialogueAjoutState();
}

class _DialogueAjoutState extends State<DialogueAjout> {
  String saisie = '';

  @override
  Widget build(BuildContext context) {
    final nom = saisie.trim();
    return AlertDialog(
      title: const Text('Ajouter une ville'),
      content: TextField(
        autofocus: true,
        decoration: const InputDecoration(labelText: 'Nom de la ville'),
        // Chaque frappe → setState → le bouton Ajouter se met à jour.
        onChanged: (texte) => setState(() => saisie = texte),
        onSubmitted: (_) {
          if (nom.isNotEmpty) Navigator.pop(context, nom);
        },
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context), // renvoie null
          child: const Text('Annuler'),
        ),
        // Champ vide → onPressed null → bouton désactivé.
        FilledButton(
          onPressed: nom.isEmpty ? null : () => Navigator.pop(context, nom),
          child: const Text('Ajouter'),
        ),
      ],
    );
  }
}
