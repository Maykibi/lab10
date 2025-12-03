import 'package:dio/dio.dart';

import '../models/profile.dart';
import '../network/rest_client.dart';

class ProfileRepository {
  late final RestClient _client;

  ProfileRepository() {
    final dio = Dio();
    _client = RestClient(dio);
  }

  Future<Profile> fetchPost(int id) async {
    // Для отладки можно оставить принты
    print('>>> fetchPost($id) called');
    final profile = await _client.getPost(id);
    print('>>> result title: ${profile.title}');
    return profile;
  }
}
