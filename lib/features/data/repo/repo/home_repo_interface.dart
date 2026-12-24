import 'package:flutter_application_1/core/api/result_api.dart';
import 'package:flutter_application_1/features/data/model/news_model.dart';

abstract interface class HomeRepoInterface {
  Future<ResultApi<NewsModel>> getNews();
  Future<ResultApi<NewsModel>> getArticles(String sourceId);
}
