import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Exercice 1.2 - Compteur de caractères')),
        body: const Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              Text('Méthode 1 : maxLength automatique'),
              SizedBox(height: 8),
              Methode1(),
              SizedBox(height: 24),
              Text('Méthode 2 : Compteur personnalisé avec controller'),
              SizedBox(height: 8),
              Methode2(),
            ],
          ),
        ),
      ),
    );
  }
}

// Méthode 1 : Utilisation de maxLength (compteur généré automatiquement)
class Methode1 extends StatelessWidget {
  const Methode1({super.key});

  @override
  Widget build(BuildContext context) {
    return const TextField(
      maxLength: 50,
      decoration: InputDecoration(
        labelText: 'Message (max 50)',
        border: OutlineInputBorder(),
      ),
    );
  }
}

// Méthode 2 : Compteur manuel avec TextEditingController
class Methode2 extends StatefulWidget {
  const Methode2({super.key});

  @override
  State<Methode2> createState() => _Methode2State();
}

class _Methode2State extends State<Methode2> {
  final TextEditingController _controller = TextEditingController();
  int _charCount = 0;
  final int _maxLength = 100;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      setState(() {
        _charCount = _controller.text.length;
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      maxLength: _maxLength,
      decoration: InputDecoration(
        labelText: 'Message personnalisé',
        border: OutlineInputBorder(),
        counterText: '$_charCount / $_maxLength',
        counterStyle: const TextStyle(color: Colors.blue),
      ),
    );
  }
}