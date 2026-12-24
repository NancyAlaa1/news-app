import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/domain/entities/news_entity.dart';
import 'package:flutter_application_1/features/presentation/view/screens/home_screen.dart';
import 'package:flutter_application_1/features/presentation/view/screens/widgets/image_news.dart';
import 'package:flutter_application_1/core/routes/app_routes.dart';

class ItemCardNews extends StatelessWidget {
  const ItemCardNews({super.key, required this.article});

  final ArticlesEntity article;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(context, AppRoutes.details, arguments: article);
      },
      child: Container(
        padding: EdgeInsets.all(8),
        margin: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ImageNews(
              image: article.urlToImage.trim().isEmpty
                  ? imageTest
                  : article.urlToImage,
            ),
            SizedBox(height: 10),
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
      ),
    );
  }
}
