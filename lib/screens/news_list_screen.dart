import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../services/news_service.dart';
import '../model/article.dart';
import 'article_detail_screen.dart';

class NewsListScreen extends StatefulWidget {
  final NewsService service;
  const NewsListScreen({super.key, required this.service});

  @override
  State<NewsListScreen> createState() => _NewsListScreenState();
}

class _NewsListScreenState extends State<NewsListScreen> {
  late Future<List<Article>> future;

  @override
  void initState() {
    super.initState();
    future = widget.service.fetchTop();
  }

  // 🟦 Convert HTTP → HTTPS (fix lỗi Flutter Web không hiển thị hình)
  String httpsImage(String? url) {
    if (url == null || url.isEmpty) return "";
    return "https://images.weserv.nl/?url=${Uri.encodeComponent(url)}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tin tức")),
      body: FutureBuilder<List<Article>>(
        future: future,
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return Center(child: Text("Lỗi: ${snap.error}"));
          }

          final list = snap.data ?? [];

          return ListView.builder(
            itemCount: list.length,
            itemBuilder: (context, index) {
              final a = list[index];

              return ListTile(
                contentPadding: const EdgeInsets.all(10),
                leading: _buildThumb(httpsImage(a.urlToImage)),

                title: Text(
                  a.title ?? "",
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),

                subtitle: Text(
                  a.description ?? "",
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),

                // 🟦 Anonymous Routing
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ArticleDetailScreen(article: a),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildThumb(String url) {
    if (url.isEmpty) {
      return Container(
        width: 80,
        height: 60,
        color: Colors.grey[300],
        child: const Icon(Icons.image_not_supported),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(6),
      child: CachedNetworkImage(
        imageUrl: url,
        width: 80,
        height: 60,
        fit: BoxFit.cover,
        placeholder: (_, __) =>
            Container(width: 80, height: 60, color: Colors.grey[200]),
        errorWidget: (_, __, ___) => Container(
          width: 80,
          height: 60,
          color: Colors.grey,
          child: const Icon(Icons.broken_image),
        ),
      ),
    );
  }
}
