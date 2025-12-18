class Article {
  final String? title;
  final String? description;
  final String? url;
  final String? urlToImage;
  final String? content;
  final String? author;
  final DateTime? publishedAt;

  Article({
    this.title,
    this.description,
    this.url,
    this.urlToImage,
    this.content,
    this.author,
    this.publishedAt,
  });

  factory Article.fromJson(Map<String, dynamic> j) {
    return Article(
      title: j['title'],
      description: j['description'],
      url: j['url'],
      urlToImage: j['urlToImage'],
      content: j['content'],
      author: j['author'],
      publishedAt: j['publishedAt'] != null
          ? DateTime.tryParse(j['publishedAt'])
          : null,
    );
  }
}
