import 'dart:convert';
import 'dart:io';

import 'package:flutter_application_1/core/api/result_api.dart';
import 'package:flutter_application_1/features/data/model/news_model.dart';
import 'package:flutter_application_1/features/data/repo/data_source/home_data_source_interface.dart';
import 'package:http/http.dart' as http;

class HomeDataSourceImp implements HomeDataSourceInterface {
  @override
  Future<ResultApi<NewsModel>> getArticles(String sourceId) async {
    try {
      Uri url = Uri.https("newsapi.org", "/v2/top-headlines", {
        "sources": sourceId,
        "apiKey": "fe3889024c19498da3a6be826bf2ea59",
      });

      var response = await http.get(url);

      if (response.statusCode >= 200 && response.statusCode < 300) {
        var responseString = response.body;
        var json = jsonDecode(responseString);
        return Success(NewsModel.fromJson(json));
      } else {
        return Error("Error From server");
      }
    } on SocketException {
      return Error("Error From internet. try again...");
    } catch (e) {
      return Error("Error $e");
    }
  }

  @override
  Future<ResultApi<NewsModel>> getNews() async {
    try {
      Uri url = Uri.https("newsapi.org", "/v2/everything", {
        "q": "bitcoin",
        "apiKey": "fe3889024c19498da3a6be826bf2ea59",
      });

      var response = await http.get(url);

      if (response.statusCode >= 200 && response.statusCode < 300) {
        var responseString = response.body;
        var json = jsonDecode(responseString);
        return Success(NewsModel.fromJson(json));
      } else {
        return Error("Error From server");
      }
    } on SocketException {
      return Error("Error From internet. try again...");
    } catch (e) {
      return Error("Error $e");
    }
  }
}
