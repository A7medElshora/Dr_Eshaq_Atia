import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as https;

import '../../app/app_constants.dart';
import '../../articles/models/article_model.dart';

class LatestUpdatesController {
  bool getArticlesSuccess = false;
  List<ArticleModel> articles = [];

  Future<void> getLatestArticles() async {
    String url =
        '${AppConstants.baseUrlForAPIs}notification/GetLastArticles';

    final uri = Uri.parse(url);
    try {
      final response = await https.get(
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
