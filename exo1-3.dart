import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Exercice 1.3 - Addition de deux nombres')),
        body: const AdditionWidget(),
      ),
    );
  }
}

class AdditionWidget extends StatefulWidget {
  const AdditionWidget({super.key});

  @override
  State<AdditionWidget> createState() => _AdditionWidgetState();
}

class _AdditionWidgetState extends State<AdditionWidget> {
  final TextEditingController _controller1 = TextEditingController();
  final TextEditingController _controller2 = TextEditingController();
  int _resultat = 0;
  String _erreur = '';

  void _additionner() {
    setState(() {
      _erreur = '';
      try {
        final int a = int.parse(_controller1.text);
        final int b = int.parse(_controller2.text);
        _resultat = a + b;
      } catch (e) {
        _erreur = 'Veuillez entrer des nombres entiers valides.';
        _resultat = 0;
      }
    });
  }

  @override
  void dispose() {
    _controller1.dispose();
    _controller2.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextField(
            controller: _controller1,
            decoration: const InputDecoration(
              labelText: 'Premier nombre',
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _controller2,
            decoration: const InputDecoration(
              labelText: 'Deuxième nombre',
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: _additionner,
            child: const Text('Additionner'),
          ),
          const SizedBox(height: 20),
          if (_erreur.isNotEmpty)
            Text(_erreur, style: const TextStyle(color: Colors.red)),
          Text(
            'Résultat : $_resultat',
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}