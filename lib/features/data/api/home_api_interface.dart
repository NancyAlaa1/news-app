import 'package:flutter_application_1/core/api/result_api.dart';
import 'package:flutter_application_1/features/data/model/news_dto.dart';

abstract interface class HomeApiInterface {
  Future<ResultApi<NewsDto>> callNewsApi();
  Future<ResultApi<NewsDto>> callArticlesApi(String sourceId);
}
