import 'package:flutter_application_1/features/domain/entities/news_entity.dart';

class NewsDto {
  String? status;
  int? totalResults;
  List<ArticlesDto>? articles;

  NewsDto({this.status, this.totalResults, this.articles});

  NewsDto.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    totalResults = json['totalResults'];

    if (json['articles'] != null) {
      articles = <ArticlesDto>[];
      json['articles'].forEach((v) {
        articles!.add(ArticlesDto.fromJson(v));
      });
    }
  }
  NewsEntity toEntity() {
    return NewsEntity(
      status ?? "",
      totalResults ?? 0,
      articles?.map((e) => e.toEntity()).toList() ?? [],
    );
  }
}

class ArticlesDto {
  SourceDto? source;
  String? author;
  String? title;
  String? description;
  String? url;
  String? urlToImage;
  String? publishedAt;
  String? content;

  ArticlesDto({
    this.source,
    this.author,
    this.title,
    this.description,
    this.url,
    this.urlToImage,
    this.publishedAt,
    this.content,
  });

  ArticlesDto.fromJson(Map<String, dynamic> json) {
    source = json['source'] != null ? SourceDto.fromJson(json['source']) : null;

    author = json['author'];
    title = json['title'];
    description = json['description'];
    url = json['url'];
    urlToImage = json['urlToImage'];
    publishedAt = json['publishedAt'];
    content = json['content'];
  }
  ArticlesEntity toEntity() {
    return ArticlesEntity(
      author ?? "",
      title ?? "",
      description ?? "",
      urlToImage ?? "",
      content ?? "",
    );
  }
}

class SourceDto {
  String? id;
  String? name;

  SourceDto({this.id, this.name});

  SourceDto.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }
}
