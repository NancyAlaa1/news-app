import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/domain/entities/news_entity.dart';
import 'package:flutter_application_1/features/presentation/view/screens/home_screen.dart';
import 'package:flutter_application_1/features/presentation/view/screens/widgets/image_news.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key, required this.article});

  final ArticlesEntity article;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Details News")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ImageNews(
                image: article.urlToImage.trim().isEmpty
                    ? imageTest
                    : article.urlToImage,
                height: 300,
              ),
              SizedBox(height: 20),
              Text(
                article.title.trim().isEmpty ? "No Title" : article.title,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              SizedBox(height: 15),
              Text(
                article.author.trim().isEmpty
                    ? "Unknown Author"
                    : article.author,
                style: Theme.of(context).textTheme.titleSmall,
              ),
              SizedBox(height: 15),
              Text(
                article.description.trim().isEmpty
                    ? "No Description"
                    : article.description,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              SizedBox(height: 15),
              Text(
                article.content.trim().isEmpty ? "No Content" : article.content,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
