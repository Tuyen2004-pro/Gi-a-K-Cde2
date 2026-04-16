import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/news_provider.dart';
import '../widgets/news_item.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String keyword = "";

  @override
  void initState() {
    super.initState();

    Future.microtask(() async {
      try {
        await Provider.of<NewsProvider>(context, listen: false)
            .fetchPosts();
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Không thể tải dữ liệu. Kiểm tra mạng!"),
            backgroundColor: Colors.red,
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<NewsProvider>(context);

    // 🔍 SEARCH
    final filteredPosts = provider.posts
        .where((post) =>
        post.title.toLowerCase().contains(keyword.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("News App"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.pushNamed(context, '/favorite');
            },
          )
        ],
      ),
      body: Column(
        children: [
          // 🔍 SEARCH BOX
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Tìm kiếm bài viết...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  keyword = value;
                });
              },
            ),
          ),

          // 📋 CONTENT
          Expanded(
            child: provider.isLoading
                ? const Center(child: CircularProgressIndicator())

            // ❌ ERROR UI + NÚT REFRESH
                : provider.errorMessage != null
                ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.wifi_off,
                      size: 60, color: Colors.grey),

                  const SizedBox(height: 10),

                  Text(
                    provider.errorMessage!,
                    style: const TextStyle(
                        color: Colors.red, fontSize: 16),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 20),

                  ElevatedButton.icon(
                    onPressed: () async {
                      try {
                        await provider.fetchPosts();
                      } catch (e) {
                        ScaffoldMessenger.of(context)
                            .showSnackBar(
                          const SnackBar(
                            content: Text(
                                "Vẫn lỗi! Kiểm tra mạng!"),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    },
                    icon: const Icon(Icons.refresh),
                    label: const Text("Thử lại"),
                  )
                ],
              ),
            )

            // 📄 LIST DATA
                : RefreshIndicator(
              onRefresh: () async {
                try {
                  await provider.fetchPosts();
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Lỗi tải lại dữ liệu!"),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              child: filteredPosts.isEmpty
                  ? const Center(
                  child: Text("Không có dữ liệu"))
                  : ListView.builder(
                itemCount: filteredPosts.length,
                itemBuilder: (context, index) {
                  final post = filteredPosts[index];

                  return NewsItem(
                    post: post,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              DetailScreen(post: post),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}