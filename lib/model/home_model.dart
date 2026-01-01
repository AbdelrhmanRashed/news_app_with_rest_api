class ArticleModel {
  String? title;
  String? author;
  String? description;
  String? urlToImage;
  String? publishedAt;

  ArticleModel({
    this.title,
    this.author,
    this.description,
    this.urlToImage,
    this.publishedAt,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      author: json["author"],
      title: json["title"],
      description: json["description"],
      urlToImage: json["urlToImage"],
      publishedAt: json["publishedAt"],
    );
  }
}
