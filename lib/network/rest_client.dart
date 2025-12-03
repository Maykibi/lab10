import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/profile.dart';

part 'rest_client.g.dart';

@RestApi(baseUrl: 'https://jsonplaceholder.typicode.com')
abstract class RestClient {
  factory RestClient(Dio dio, {String baseUrl}) = _RestClient;

  // GET https://jsonplaceholder.typicode.com/posts/1
  @GET('/posts/{id}')
  Future<Profile> getPost(@Path('id') int id);
}
