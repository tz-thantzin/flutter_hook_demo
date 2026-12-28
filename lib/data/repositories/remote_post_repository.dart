import 'package:dio/dio.dart';
import 'package:flutter_hook_demo/core/error/app_exception.dart';
import 'package:flutter_hook_demo/data/api/post_api.dart';
import 'package:flutter_hook_demo/domain/entities/post.dart';
import 'package:flutter_hook_demo/domain/repositories/post_repository.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final postRepositoryProvider = Provider<PostRepository>(
  (ref) => RemotePostRepository(ref.watch(postApiProvider)),
);

class RemotePostRepository implements PostRepository {
  const RemotePostRepository(this._api);

  final PostApi _api;

  @override
  Future<List<Post>> fetchPosts() async {
    try {
      final posts = await _api.getPosts();
      return [for (final post in posts) post.toEntity()];
    } on DioException catch (error) {
      throw _toAppException(error);
    }
  }

  AppException _toAppException(DioException error) {
    if (error.error is FormatException) return const InvalidResponseException();

    return switch (error.response?.statusCode) {
      final statusCode? => ServerException(statusCode),
      null => const NetworkException(),
    };
  }
}
