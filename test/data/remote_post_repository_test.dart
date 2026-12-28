import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_hook_demo/core/error/app_exception.dart';
import 'package:flutter_hook_demo/data/api/post_api.dart';
import 'package:flutter_hook_demo/data/repositories/remote_post_repository.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  RemotePostRepository createRepository(ResponseBody Function() respond) {
    final dio = Dio(BaseOptions(baseUrl: 'https://example.com'))
      ..httpClientAdapter = _FakeAdapter(respond);
    return RemotePostRepository(PostApi(dio));
  }

  ResponseBody json(String body, [int statusCode = 200]) =>
      ResponseBody.fromString(
        body,
        statusCode,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
        },
      );

  test('returns the posts from the API', () async {
    final repository = createRepository(
      () => json('[{"userId": 1, "id": 2, "title": "Title", "body": "Body"}]'),
    );

    final posts = await repository.fetchPosts();

    expect(posts.single.id, 2);
    expect(posts.single.title, 'Title');
  });

  test('throws ServerException for an error status', () {
    final repository = createRepository(() => json('{}', 503));

    expect(
      repository.fetchPosts(),
      throwsA(
        isA<ServerException>().having((e) => e.statusCode, 'statusCode', 503),
      ),
    );
  });

  test('throws NetworkException when the server cannot be reached', () {
    final repository = createRepository(() => throw Exception('offline'));

    expect(repository.fetchPosts(), throwsA(isA<NetworkException>()));
  });

  test('throws InvalidResponseException when the body is not JSON', () {
    final repository = createRepository(() => json('<html>'));

    expect(repository.fetchPosts(), throwsA(isA<InvalidResponseException>()));
  });
}

class _FakeAdapter implements HttpClientAdapter {
  _FakeAdapter(this._respond);

  final ResponseBody Function() _respond;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async => _respond();

  @override
  void close({bool force = false}) {}
}
