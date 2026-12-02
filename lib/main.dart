import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exemple GET simple',
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  // Fonction pour récupérer les données depuis l'API
  Future<void> fetchData() async {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/posts/1'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      print('Titre: ${data['title']}');
    } else {
      throw Exception('Erreur lors de la récupération');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Exemple GET')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            fetchData(); // On lance la requête quand on clique
          },
          child: Text('Charger le post'),
        ),
      ),
    );
  }
}