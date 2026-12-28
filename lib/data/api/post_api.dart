import 'package:dio/dio.dart';
import 'package:flutter_hook_demo/core/network/dio_provider.dart';
import 'package:flutter_hook_demo/data/response/post_response.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:retrofit/retrofit.dart';

part 'post_api.g.dart';

final postApiProvider = Provider<PostApi>(
  (ref) => PostApi(ref.watch(dioProvider)),
);

/// The posts endpoints. Retrofit generates the requests from this class.
@RestApi()
abstract class PostApi {
  factory PostApi(Dio dio) = _PostApi;

  @GET('/posts')
  Future<List<PostResponse>> getPosts();
}
