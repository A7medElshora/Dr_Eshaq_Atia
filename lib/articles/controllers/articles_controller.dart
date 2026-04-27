import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

import '../../app/app_constants.dart';
import '../models/article_model.dart';

class ArticlesController {
  bool getArticlesSuccess = false;
  List<ArticleModel> articles = [];

  Future<void> getArticles() async {
    String url =
        '${AppConstants.baseUrlForAPIs}articles_service/get_all_articles';

    final uri = Uri.parse(url);
    try {
      final response = await http.get(
        uri,
      );
      if (response.statusCode == 200) {
        getArticlesSuccess = true;
        var jd = jsonDecode(response.body) as List;
        articles = jd.map((e) => ArticleModel.fromJson(e)).toList();
      } else {
        getArticlesSuccess = false;
      }
    }on SocketException {
      AppConstants.openToasterForFailure('تأكد من الاتصال بالانترنت');
    }  catch (e) {
      rethrow;
    }
  }
}
