import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post_model.dart';

class ApiService {
  static Future<List<Post>> fetchPosts() async {
    final url =
        'https://newsapi.org/v2/top-headlines?country=us&apiKey=85f2d8686e0d46bda2ba9c10aa1365b1';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      List articles = data['articles'];

      // 🔥 LỌC CHỈ GIỮ BÀI CÓ ẢNH HỢP LỆ
      final filtered = articles.where((e) {
        final img = e['urlToImage'];
        return img != null &&
            img.toString().isNotEmpty &&
            img.toString().startsWith("http") &&
            e['title'] != null;
      }).toList();

      return filtered.map((e) => Post.fromJson(e)).toList();
    } else {
      throw Exception("Lỗi API");
    }
  }
}