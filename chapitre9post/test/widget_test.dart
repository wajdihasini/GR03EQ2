import 'package:flutter_test/flutter_test.dart';
import 'package:posts_mvc/models/post.dart';

void main() {
  test('Post.fromJson / toJson', () {
    final post = Post.fromJson({
      'id': 1,
      'userId': 2,
      'title': 'Titre 1',
      'body': 'Contenu',
    });

    expect(post.id, 1);
    expect(post.title, 'Titre 1');
    expect(post.toJson(), {'userId': 2, 'title': 'Titre 1', 'body': 'Contenu'});
  });
}
