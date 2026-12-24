import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/routes/app_routes.dart';
import 'package:flutter_application_1/features/presentation/view/screens/details_screen.dart';
import 'package:flutter_application_1/features/presentation/view/screens/home_screen.dart';
import 'package:flutter_application_1/theme/app_theme.dart';
import 'package:flutter_application_1/features/domain/entities/news_entity.dart';

void main() async {
  runApp(const NewsApp());
}

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.lightTheme,
      themeMode: ThemeMode.light,
      initialRoute: AppRoutes.home,

      routes: {AppRoutes.home: (context) => HomeScreen()},

      onGenerateRoute: (settings) {
        if (settings.name == AppRoutes.details) {
          final article = settings.arguments as ArticlesEntity;

          return MaterialPageRoute(
            builder: (context) => DetailsScreen(article: article),
          );
        }

        return null;
      },
    );
  }
}
