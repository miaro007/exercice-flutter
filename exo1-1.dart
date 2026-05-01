import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Exercice 1.1 - Centrer un TextField')),
        body: const Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Méthode 1 : Center', style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                Methode1(),
                SizedBox(height: 30),
                Text('Méthode 2 : Align', style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                Methode2(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Méthode 1 : Utilisation de Center
class Methode1 extends StatelessWidget {
  const Methode1({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      color: Colors.grey[200],
      child: const Center(
        child: SizedBox(
          width: 250,
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Champ centré (Center)',
              border: OutlineInputBorder(),
            ),
          ),
        ),
      ),
    );
  }
}

// Méthode 2 : Utilisation de Align
class Methode2 extends StatelessWidget {
  const Methode2({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      color: Colors.grey[300],
      child: const Align(
        alignment: Alignment.center,
        child: SizedBox(
          width: 250,
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Champ centré (Align)',
              border: OutlineInputBorder(),
            ),
          ),
        ),
      ),
    );
  }
}