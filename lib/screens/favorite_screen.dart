import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/news_provider.dart';
import '../widgets/news_item.dart';
import 'detail_screen.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<NewsProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Bài viết yêu thích"),
        centerTitle: true,
      ),
      body: provider.favorites.isEmpty
          ? const Center(
        child: Text(
          "Chưa có bài viết yêu thích",
          style: TextStyle(fontSize: 16),
        ),
      )
          : ListView.builder(
        itemCount: provider.favorites.length,
        itemBuilder: (context, index) {
          final post = provider.favorites[index];

          return Stack(
            children: [
              // 👉 ITEM GIỐNG HOME
              NewsItem(
                post: post,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailScreen(post: post),
                    ),
                  );
                },
              ),

              // 👉 NÚT XOÁ YÊU THÍCH (UI XỊN HƠN)
              Positioned(
                right: 15,
                top: 10,
                child: InkWell(
                  onTap: () {
                    provider.toggleFavorite(post);

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Đã bỏ khỏi yêu thích"),
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(
                      Icons.favorite,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}