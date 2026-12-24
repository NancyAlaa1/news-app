import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/domain/entities/news_entity.dart';
import 'package:flutter_application_1/features/presentation/view/screens/home_screen.dart';
import 'package:flutter_application_1/features/presentation/view/screens/widgets/image_news.dart';

class ItemCardNews extends StatelessWidget {
  const ItemCardNews({super.key, required this.article});
  final ArticlesEntity article;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      margin: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: .start,
        spacing: 10,
        children: [
          ImageNews(
            image: article.urlToImage.trim().isEmpty
                ? imageTest
                : article.urlToImage,
          ),
          Text(
            article.author.trim().isEmpty ? "Unknown Author" : article.author,
            style: Theme.of(context).textTheme.titleSmall,
          ),
          Text(
            article.title.trim().isEmpty ? "No Title" : article.title,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ],
      ),
    );
  }
}
