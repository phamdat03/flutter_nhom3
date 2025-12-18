import 'dart:convert';
import 'package:http/http.dart' as http;

import '../model/article.dart';

class NewsService {
  static const String _base = "https://newsapi.org/v2";
  final String apiKey;

  const NewsService({required this.apiKey});

  Future<List<Article>> fetchTop() async {
    final url = Uri.parse(
      "$_base/top-headlines?country=us&pageSize=30&apiKey=$apiKey",
    );
    final res = await http.get(url);

    if (res.statusCode != 200) {
      final errorJson = jsonDecode(res.body);
      throw Exception(
        "Failed (${res.statusCode}): ${errorJson['message'] ?? 'Unknown API error'}",
      );
    }

    final json = jsonDecode(res.body);
    if (json['status'] != 'ok') {
      throw Exception(
        "API Status Error: ${json['message'] ?? 'Status not ok'}",
      );
    }

    return (json['articles'] as List).map((e) => Article.fromJson(e)).toList();
  }
}
