import 'package:flutter_application_1/core/api/result_api.dart';
import 'package:flutter_application_1/features/data/model/news_model.dart';

import 'package:flutter_application_1/features/data/repo/data_source/home_data_source_interface.dart';
import 'package:flutter_application_1/features/data/repo/repo/home_repo_interface.dart';

class HomeRepoImp implements HomeRepoInterface {
  final HomeDataSourceInterface dataSource;

  HomeRepoImp(this.dataSource);

  @override
  Future<ResultApi<NewsModel>> getNews() async => await dataSource.getNews();

  @override
  Future<ResultApi<NewsModel>> getArticles(String sourceId) {
    return dataSource.getArticles(sourceId);
  }
}
