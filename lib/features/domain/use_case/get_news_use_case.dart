import 'package:flutter_application_1/core/api/result_api.dart';
import 'package:flutter_application_1/features/domain/entities/news_entity.dart';
import 'package:flutter_application_1/features/domain/repo/home_repo_interface.dart';

class GetNewsUseCase {
  final HomeRepoInterface _repo;
  GetNewsUseCase(this._repo);

  Future<ResultApi<NewsEntity>> invoke() async => await _repo.getNews();
}
