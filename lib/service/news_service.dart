import 'package:news_cloud/models/article_model.dart';
import 'package:dio/dio.dart';

class NewsService {
  final Dio _dio;
  NewsService(this._dio);

  Future<List<ArticleModel>> getNews({required String category}) async {
    try {
      return await Future.delayed(Duration(seconds: 2), () async {
        Response response = await _dio.get(
          // url,
          'https://gnews.io/api/v4/top-headlines?apikey=b8823c79d63218cde53eaf14fa047be8&country=eg&lang=ar&category=$category',
        );
        Map<String, dynamic> jsonData = response.data;

        List<dynamic> articles = jsonData['articles'];

        List<ArticleModel> articlesList = [];

        for (var article in articles) {
          ArticleModel articleModel = ArticleModel.fromJson(article);
          articlesList.add(articleModel);
        }
        return articlesList;
      });
    } catch (e) {
      return [];
    }
  }
}
