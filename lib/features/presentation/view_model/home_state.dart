import 'package:flutter_application_1/features/domain/entities/news_entity.dart';

sealed class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeSuccess extends HomeState {
  List<ArticlesEntity> articles;
  HomeSuccess(this.articles);
}

class HomeError extends HomeState {
  String messageError;
  HomeError(this.messageError);
}
