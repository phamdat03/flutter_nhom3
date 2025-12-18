import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:url_launcher/url_launcher.dart';
import '../model/article.dart';

class ArticleDetailScreen extends StatelessWidget {
  final Article article;

  const ArticleDetailScreen({super.key, required this.article});

  // 🟦 Convert HTTP → HTTPS (fix lỗi Flutter Web)
  String httpsImage(String? url) {
    if (url == null || url.isEmpty) return "";
    return "https://images.weserv.nl/?url=${Uri.encodeComponent(url)}";
  }

  Future<void> _openLink() async {
    if (article.url == null || article.url!.isEmpty) return;
    final uri = Uri.parse(article.url!);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final time = article.publishedAt != null
        ? article.publishedAt!.toLocal().toString().split(".").first
        : "";

    return Scaffold(
      appBar: AppBar(
        title: const Text("Chi tiết bài viết"),
        actions: [
          IconButton(icon: const Icon(Icons.open_in_new), onPressed: _openLink),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ảnh tiêu đề
            if (article.urlToImage != null)
              CachedNetworkImage(
                imageUrl: httpsImage(article.urlToImage),
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
                placeholder: (_, __) =>
                    Container(height: 200, color: Colors.grey[200]),
                errorWidget: (_, __, ___) => Container(
                  height: 200,
                  color: Colors.grey,
                  child: const Icon(Icons.broken_image),
                ),
              ),

            const SizedBox(height: 12),

            Text(
              article.title ?? "",
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            if (time.isNotEmpty) Text("Ngày đăng: $time"),
            const SizedBox(height: 12),

            if (article.description != null)
              Text(article.description!, style: const TextStyle(fontSize: 16)),

            const SizedBox(height: 12),

            if (article.content != null)
              Text(
                article.content!,
                style: const TextStyle(fontSize: 15, color: Colors.black87),
              ),

            const SizedBox(height: 20),

            ElevatedButton.icon(
              icon: const Icon(Icons.link),
              label: const Text("Mở bài viết gốc"),
              onPressed: _openLink,
            ),
          ],
        ),
      ),
    );
  }
}
