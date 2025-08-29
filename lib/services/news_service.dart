import 'package:dio/dio.dart';
import 'package:news_app/models/article_model.dart';

class NewsService {
  final Dio _dio = Dio();
  Future<List<ArticleModel>> getNews({required String category}) async {
    try {
      var response = await _dio.get(
          'https://newsapi.org/v2/everything?q=$category&apiKey=8e23cc84d26c410299c041f5314b658c');

      //https://newsapi.org/v2/top-headlines?country=us&apiKey=8e23cc84d26c410299c041f5314b658c&category=$category

      //https://newsapi.org/v2/everything?q=bitcoin&apiKey=8e23cc84d26c410299c041f5314b658c
      //https://newsapi.org/v2/everything?q=bitcoin&apiKey=8e23cc84d26c410299c041f5314b658c

      Map<String, dynamic> jsondata = response.data;
      List<dynamic> articles = jsondata['articles'];
      List<ArticleModel> articlesList = [];

      for (int i = 0; i < articles.length; i++) {
        ArticleModel articleModel = ArticleModel(
            title: articles[i]['title'],
            subtitle: articles[i]['description'],
            urlToImage: articles[i]['urlToImage']);
        articlesList.add(articleModel);
      }

      return articlesList;
    } on Exception catch (e) {
      return [];
      // TODO
    }
  }
}
