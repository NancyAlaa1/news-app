import 'package:flutter_application_1/core/api/result_api.dart';
import 'package:flutter_application_1/features/domain/entities/news_entity.dart';

import 'package:flutter_application_1/features/domain/repo/home_data_source_interface.dart';
import 'package:flutter_application_1/features/domain/repo/home_repo_interface.dart';

class HomeRepoImp implements HomeRepoInterface {
  final HomeDataSourceInterface _dataSource;
  HomeRepoImp(this._dataSource);

  @override
  Future<ResultApi<NewsEntity>> getNews() async => await _dataSource.getNews();

  @override
  Future<ResultApi<NewsEntity>> getArticles(String sourceId) async =>
      await _dataSource.getArticles(sourceId);
}
