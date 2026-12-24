import 'package:flutter_application_1/core/api/result_api.dart';
import 'package:flutter_application_1/features/domain/entities/news_entity.dart';

abstract interface class HomeRepoInterface {
  Future<ResultApi<NewsEntity>> getNews();
  Future<ResultApi<NewsEntity>> getArticles(String sourceId);
}
