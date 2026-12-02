import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/post.dart';

/// Erreur lisible affichée dans l'interface.
class ApiException implements Exception {
  final String message;
  const ApiException(this.message);

  @override
  String toString() => message;
}

/// Couche d'accès aux données (partie MODEL du MVC) :
/// toutes les requêtes HTTP passent par ici.
class ApiService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  final http.Client _client;

  ApiService({http.Client? client}) : _client = client ?? http.Client();

  /// GET /posts
  Future<List<Post>> fetchPosts() async {
    final response = await _client
        .get(Uri.parse('$_baseUrl/posts'))
        .timeout(const Duration(seconds: 10));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body) as List<dynamic>;
      return data
          .map((e) => Post.fromJson(e as Map<String, dynamic>))
          .toList();
    }
    throw ApiException('Erreur serveur (${response.statusCode})');
  }

  /// POST /posts
  Future<Post> createPost(Post post) async {
    final response = await _client
        .post(
          Uri.parse('$_baseUrl/posts'),
          headers: {'Content-Type': 'application/json; charset=UTF-8'},
          body: jsonEncode(post.toJson()),
        )
        .timeout(const Duration(seconds: 10));

    if (response.statusCode == 201) {
      return Post.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
    }
    throw ApiException('Échec de l\'envoi (${response.statusCode})');
  }
}
