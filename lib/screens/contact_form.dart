import 'package:flutter/material.dart';
import '../models/contact_model.dart';
import '../widgets/custom_text_field.dart';

class ContactForm extends StatefulWidget {
  const ContactForm({super.key});

  @override
  State<ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends State<ContactForm> {
  final _formKey = GlobalKey<FormState>();
  final _nomController = TextEditingController();
  final _emailController = TextEditingController();
  final _telController = TextEditingController();
  final _messageController = TextEditingController();

  @override
  void dispose() {
    _nomController.dispose();
    _emailController.dispose();
    _telController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _envoyer() {
    if (_formKey.currentState!.validate()) {
      final contact = ContactModel(
        nom: _nomController.text.trim(),
        email: _emailController.text.trim(),
        telephone: _telController.text.trim(),
        message: _messageController.text.trim(),
      );
      // Navigation par route nommée + passage des données en arguments
      Navigator.pushNamed(context, '/confirmation', arguments: contact);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contact')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CustomTextField(
                controller: _nomController,
                label: 'Nom',
                icon: Icons.person,
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Le nom est requis' : null,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _emailController,
                label: 'Email',
                icon: Icons.email,
                keyboardType: TextInputType.emailAddress,
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'L\'email est requis';
                  if (!RegExp(r'^\S+@\S+\.\S+$').hasMatch(v.trim())) {
                    return 'Veuillez entrer un email valide';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _telController,
                label: 'Téléphone',
                icon: Icons.phone,
                keyboardType: TextInputType.phone,
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Le téléphone est requis';
                  if (!RegExp(r'^\+?\d{8,15}$').hasMatch(v.trim())) {
                    return 'Numéro invalide (8 à 15 chiffres)';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _messageController,
                label: 'Message',
                icon: Icons.message,
                keyboardType: TextInputType.multiline,
                maxLines: 5,
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Message requis' : null,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _envoyer,
                child: const Text('Envoyer'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
