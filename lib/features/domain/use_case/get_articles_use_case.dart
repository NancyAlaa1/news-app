import 'package:flutter_application_1/core/api/result_api.dart';
import 'package:flutter_application_1/features/domain/entities/news_entity.dart';
import 'package:flutter_application_1/features/domain/repo/home_repo_interface.dart';

class GetArticlesUseCase {
  final HomeRepoInterface _repo;

  GetArticlesUseCase(this._repo);

  Future<ResultApi<NewsEntity>> invoke(String sourceId) async =>
      await _repo.getArticles(sourceId);
}
