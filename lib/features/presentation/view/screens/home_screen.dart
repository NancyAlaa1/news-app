import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/data/model/news_model.dart';
import 'package:flutter_application_1/features/data/repo/data_source/home_data_source_imp.dart';
import 'package:flutter_application_1/features/data/repo/repo/home_repo_imp.dart';
import 'package:flutter_application_1/features/presentation/view/screens/widgets/image_news.dart';
import 'package:flutter_application_1/features/presentation/view_model/home_cubit.dart';
import 'package:flutter_application_1/features/presentation/view_model/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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
        create: (context) =>
            HomeCubit(HomeRepoImp(HomeDataSourceImp()))..fetchNews(),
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

  Widget _successView(List<Article> articles) {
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

class ItemCardNews extends StatelessWidget {
  const ItemCardNews({super.key, required this.article});

  final Article article;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      margin: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ImageNews(image: article.urlToImage ?? imageTest),
          SizedBox(height: 10),
          Text(
            article.author ?? "",
            style: Theme.of(context).textTheme.titleSmall,
          ),
          Text(
            article.title ?? "",
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ],
      ),
    );
  }
}
