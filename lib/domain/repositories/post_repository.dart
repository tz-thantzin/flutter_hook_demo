import 'package:flutter_hook_demo/domain/entities/post.dart';

abstract interface class PostRepository {
  Future<List<Post>> fetchPosts();
}
