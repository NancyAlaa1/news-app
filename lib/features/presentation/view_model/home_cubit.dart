import 'package:flutter_application_1/features/domain/entities/news_entity.dart';
import 'package:flutter_application_1/features/domain/use_case/get_articles_use_case.dart';
import 'package:flutter_application_1/features/domain/use_case/get_news_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application_1/core/api/result_api.dart';
import 'package:flutter_application_1/features/presentation/view_model/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._getNewsUseCase, this._getArticlesUseCase)
    : super(HomeInitial());

  final GetNewsUseCase _getNewsUseCase;
  final GetArticlesUseCase _getArticlesUseCase;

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
    var result = await _getNewsUseCase.invoke();
    switch (result) {
      case Success<NewsEntity>():
        emit(HomeSuccess(result.data.articles));
      case Error<NewsEntity>():
        emit(HomeError(result.error));
    }
  }

  void _source() {}
  void _getArticles(String sourceId) async {
    emit(HomeLoading());

    var result = await _getArticlesUseCase.invoke(sourceId);

    switch (result) {
      case Success<NewsEntity>():
        emit(HomeSuccess(result.data.articles));

      case Error<NewsEntity>():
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
