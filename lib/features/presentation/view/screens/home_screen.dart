import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/data/api/home_api_imp.dart';
import 'package:flutter_application_1/features/data/repo/data_source/home_data_source_imp.dart';
import 'package:flutter_application_1/features/data/repo/repo/home_repo_imp.dart';
import 'package:flutter_application_1/features/domain/entities/news_entity.dart';
import 'package:flutter_application_1/features/domain/use_case/get_articles_use_case.dart';
import 'package:flutter_application_1/features/domain/use_case/get_news_use_case.dart';
import 'package:flutter_application_1/features/presentation/view_model/home_cubit.dart';
import 'package:flutter_application_1/features/presentation/view_model/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application_1/features/presentation/view/screens/widgets/item_card_news.dart';

String imageTest =
    "https://images.unsplash.com/photo-1504711434969-e33886168f5c?w=600";

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("News")),
      body: BlocProvider(
        create: (context) {
          final repo = HomeRepoImp(HomeDataSourceImp(HomeApiImp()));

          final getNewsUseCase = GetNewsUseCase(repo);
          final getArticlesUseCase = GetArticlesUseCase(repo);

          return HomeCubit(getNewsUseCase, getArticlesUseCase)..fetchNews();
        },
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state is HomeSuccess) {
              return _successView(state.articles);
            }

            if (state is HomeError) {
              return _errorView(state.messageError);
            }

            return _loadingView();
          },
        ),
      ),
    );
  }

  Widget _successView(List<ArticlesEntity> articles) {
    return ListView.builder(
      itemBuilder: (context, index) => ItemCardNews(article: articles[index]),
      itemCount: articles.length,
    );
  }

  Widget _loadingView() {
    return Center(child: CircularProgressIndicator());
  }

  Widget _errorView(String error) {
    return Center(
      child: Text(error, style: TextStyle(fontSize: 30, color: Colors.red)),
    );
  }
}
