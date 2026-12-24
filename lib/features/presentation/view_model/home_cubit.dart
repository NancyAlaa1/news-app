import 'package:flutter_application_1/features/data/repo/repo/home_repo_interface.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application_1/core/api/result_api.dart';
import 'package:flutter_application_1/features/data/model/news_model.dart';
import 'package:flutter_application_1/features/presentation/view_model/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._repo) : super(HomeInitial());
  final HomeRepoInterface _repo;

  void intent(IntentNews intent) {
    switch (intent) {
      case GetArticles():
        _getArticles(intent.sourceId);
      case Source():
        _source();
    }
  }

  void fetchNews() async {
    emit(HomeLoading());
    var result = await _repo.getNews();
    switch (result) {
      case Success<NewsModel>():
        emit(HomeSuccess(result.data.articles ?? []));
      case Error<NewsModel>():
        emit(HomeError(result.error));
    }
  }

  void _source() {}
  void _getArticles(String sourceId) async {
    emit(HomeLoading());

    var result = await _repo.getArticles(sourceId);

    switch (result) {
      case Success<NewsModel>():
        emit(HomeSuccess(result.data.articles ?? []));

      case Error<NewsModel>():
        emit(HomeError(result.error));
    }
  }
}

sealed class IntentNews {}

class GetArticles extends IntentNews {
  final String sourceId;

  GetArticles(this.sourceId);
}

class Source extends IntentNews {}
