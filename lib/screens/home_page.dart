import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      ('Exemple : Inscription', '/inscription'),
      ('Exercice : Contact', '/contact'),
      ('Challenge : Formulaire multi-écrans', '/challenge'),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Chapitre 6 - Formulaires')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final item in items)
            Card(
              child: ListTile(
                title: Text(item.$1),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () => Navigator.pushNamed(context, item.$2),
              ),
            ),
        ],
      ),
    );
  }
}
