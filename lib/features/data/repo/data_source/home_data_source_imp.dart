import 'package:flutter_application_1/core/api/result_api.dart';
import 'package:flutter_application_1/features/data/api/home_api_interface.dart';
import 'package:flutter_application_1/features/data/model/news_dto.dart';
import 'package:flutter_application_1/features/domain/entities/news_entity.dart';
import 'package:flutter_application_1/features/domain/repo/home_data_source_interface.dart';

class HomeDataSourceImp implements HomeDataSourceInterface {
  final HomeApiInterface _api;
  HomeDataSourceImp(this._api);

  @override
  Future<ResultApi<NewsEntity>> getNews() async {
    final result = await _api.callNewsApi();
    switch (result) {
      case Success<NewsDto>():
        return Success(result.data.toEntity());
      case Error<NewsDto>():
        return Error(result.error);
    }
  }

  @override
  Future<ResultApi<NewsEntity>> getArticles(String sourceId) async {
    final result = await _api.callArticlesApi(sourceId);

    switch (result) {
      case Success<NewsDto>():
        return Success(result.data.toEntity());

      case Error<NewsDto>():
        return Error(result.error);
    }
  }
}
