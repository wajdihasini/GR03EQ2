import 'package:flutter/material.dart';
import '../models/contact_model.dart';

class ConfirmationPage extends StatelessWidget {
  const ConfirmationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final contact = ModalRoute.of(context)!.settings.arguments as ContactModel;

    return Scaffold(
      appBar: AppBar(title: const Text('Confirmation')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('🎉 Merci pour votre message !',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Text('Nom : ${contact.nom}'),
            Text('Email : ${contact.email}'),
            Text('Téléphone : ${contact.telephone}'),
            const SizedBox(height: 8),
            const Text('Message :',
                style: TextStyle(fontWeight: FontWeight.bold)),
            Text(contact.message),
          ],
        ),
      ),
    );
  }
}
