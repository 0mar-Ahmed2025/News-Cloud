class ArticleModel {
  final String? image;
  final String title;
  final String? subTitle;
  final String url;

  const ArticleModel({
    required this.image,
    required this.title,
    required this.subTitle,
    required this.url,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      url: json['url'],
      image: json['image'],
      title: json['title'],
      subTitle: json['description'],
    );
  }
}
