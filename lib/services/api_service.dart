import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post.dart';
import '../config/api_config.dart';

class ApiService {
  static Future<List<Post>> fetchPosts() async {
    try {
      final response = await http.get(Uri.parse(ApiConfig.baseUrl));

      if (response.statusCode == 200) {
        List<dynamic> jsonData = json.decode(response.body);
        return jsonData.map((e) => Post.fromJson(e)).toList();
      } else {
        throw Exception('Server error: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Koneksi gagal: $e');
    }
  }
}
