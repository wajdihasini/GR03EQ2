import 'package:flutter/material.dart';
import 'screens/home_page.dart';
import 'screens/inscription_form.dart';
import 'screens/exercice_contact_form.dart';
import 'screens/contact_form.dart';
import 'screens/confirmation_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chapitre 6',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.deepPurple, useMaterial3: true),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/inscription': (context) => Scaffold(
              appBar: AppBar(title: const Text('Inscription')),
              body: const InscriptionForm(),
            ),
        '/contact': (context) => Scaffold(
              appBar: AppBar(title: const Text('Contact')),
              body: const ExerciceContactForm(),
            ),
        '/challenge': (context) => const ContactForm(),
        '/confirmation': (context) => const ConfirmationPage(),
      },
    );
  }
}
