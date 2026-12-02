# Posts MVC – Challenge Flutter (débutant)

Mini-application qui :
1. récupère les posts via `GET https://jsonplaceholder.typicode.com/posts`
2. les affiche dans une `ListView` (avec `FutureBuilder`)
3. propose un formulaire (`TextFormField`)
4. envoie un nouveau post via `POST`
5. affiche un message de réussite ou d'erreur (SnackBar)
6. suit l'architecture MVC

## Lancer le projet

**Windows** : double-cliquez sur `setup.bat`
**macOS / Linux** : `chmod +x setup.sh && ./setup.sh`

Puis : `flutter run`

Le script lance `flutter create .`, qui ajoute les dossiers `android/`, `ios/`, `web/`… sans toucher à `lib/`, `test/` ni `pubspec.yaml`. Il ajoute aussi la permission INTERNET dans le manifeste Android.

Pour le faire à la main : `flutter create --project-name posts_mvc .` puis `flutter pub get`.

## Structure

```
lib/
├── main.dart
├── models/post.dart                 # Model
├── services/api_service.dart        # Accès API (GET / POST)
├── controllers/post_controller.dart # Controller (logique + try/catch)
└── views/post_view.dart             # View (formulaire + liste)
```

> JSONPlaceholder ne sauvegarde pas réellement les posts (il renvoie toujours `id: 101`) :
> le nouveau post est ajouté localement en haut de la liste.
