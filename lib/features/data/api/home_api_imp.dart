import 'dart:convert';
import 'dart:io';

import 'package:flutter_application_1/core/api/result_api.dart';
import 'package:flutter_application_1/features/data/api/home_api_interface.dart';
import 'package:flutter_application_1/features/data/model/news_dto.dart';
import 'package:http/http.dart' as http;

class HomeApiImp implements HomeApiInterface {
  @override
  Future<ResultApi<NewsDto>> callNewsApi() async {
    try {
      Uri url = Uri.https("newsapi.org", "/v2/everything", {
        "q": "bitcoin",
        "apiKey": "85f01c6361fb4ceba0e23ddcd3214f45",
      });
      var response = await http.get(url);
      if (response.statusCode >= 200 && response.statusCode < 300) {
        var responseString = response.body;
        var json = jsonDecode(responseString);
        final dto = NewsDto.fromJson(json);
        return Success(dto);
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
  Future<ResultApi<NewsDto>> callArticlesApi(String sourceId) async {
    try {
      Uri url = Uri.https("newsapi.org", "/v2/everything", {
        "sources": sourceId,
        "apiKey": "85f01c6361fb4ceba0e23ddcd3214f45",
      });

      var response = await http.get(url);

      if (response.statusCode >= 200 && response.statusCode < 300) {
        var responseString = response.body;
        var json = jsonDecode(responseString);

        final dto = NewsDto.fromJson(json);

        return Success(dto);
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
