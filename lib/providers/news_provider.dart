import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../services/api_service.dart';

class NewsProvider extends ChangeNotifier {
  List<Post> posts = [];
  List<Post> favorites = [];

  bool isLoading = false;
  String? errorMessage;

  // 🔥 FETCH API
  Future<void> fetchPosts() async {
    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      posts = await ApiService.fetchPosts();

      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      errorMessage = "Không thể tải dữ liệu. Kiểm tra mạng!";
      notifyListeners();
      throw e;
    }
  }

  // ❤️ FAVORITE
  void toggleFavorite(Post post) {
    if (favorites.contains(post)) {
      favorites.remove(post);
    } else {
      favorites.add(post);
    }
    notifyListeners();
  }

  bool isFavorite(Post post) {
    return favorites.contains(post);
  }
}