import '../models/post.dart';
import '../services/api_service.dart';

/// Résultat d'une action, utilisé par la vue pour afficher
/// un message de réussite ou d'erreur.
class ActionResult {
  final bool success;
  final String message;
  const ActionResult(this.success, this.message);
}

/// CONTROLLER : fait le lien entre la vue et le modèle.
/// La vue ne parle jamais directement à l'API.
class PostController {
  final ApiService _api;

  PostController({ApiService? api}) : _api = api ?? ApiService();

  final List<Post> _posts = [];

  /// Liste actuelle des posts (lecture seule pour la vue).
  List<Post> get posts => List.unmodifiable(_posts);

  /// Charge les posts depuis l'API (utilisé par le FutureBuilder).
  Future<List<Post>> loadPosts() async {
    try {
      final result = await _api.fetchPosts();
      _posts
        ..clear()
        ..addAll(result);
      return posts;
    } on ApiException {
      rethrow;
    } catch (_) {
      throw const ApiException(
        'Impossible de charger les posts. Vérifiez votre connexion.',
      );
    }
  }

  /// Validation des champs du formulaire.
  String? validateTitle(String? value) =>
      (value == null || value.trim().isEmpty) ? 'Le titre est obligatoire' : null;

  String? validateBody(String? value) =>
      (value == null || value.trim().isEmpty) ? 'Le contenu est obligatoire' : null;

  /// Envoie un nouveau post via POST.
  Future<ActionResult> addPost(String title, String body) async {
    try {
      final created = await _api.createPost(
        Post(title: title.trim(), body: body.trim()),
      );
      // JSONPlaceholder ne sauvegarde pas réellement le post :
      // on l'ajoute en tête de liste localement pour l'afficher.
      _posts.insert(0, created);
      return ActionResult(true, 'Post envoyé avec succès (id ${created.id})');
    } on ApiException catch (e) {
      return ActionResult(false, e.message);
    } catch (_) {
      return const ActionResult(
        false,
        'Erreur réseau : le post n\'a pas pu être envoyé.',
      );
    }
  }
}
