import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        // Changement de la couleur de fond via backgroundColor
        backgroundColor: Colors.lightBlue[50],
        body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Permet de centrer verticalement le texte
            const Expanded(
              child: Center(
                child: Text(
                  'Bienvenue',
                  style: TextStyle(
                    fontSize: 36,      // Taille du texte
                    color: Colors.deepPurple, // Couleur du texte
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            // Bouton en bas
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // Rien ne se produit (action vide)
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('Valider'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}