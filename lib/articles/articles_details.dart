import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';

import '../app/app_constants.dart';
import '../app/components/custom_scaffold.dart';
import 'models/article_model.dart';

class ArticleDetails extends StatelessWidget {
  final ArticleModel article;

  const ArticleDetails({
    super.key,
    required this.article,
  });

  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    double h = MediaQuery.of(context).size.height;
    return CustomScaffold(
     appBarTitle: article.title ?? '',

      body: SingleChildScrollView(
        child: Column(
          children: [

            if (article.img != null)
              Container(
                  width: w,
                  height: h * 0.3,
                  decoration: BoxDecoration(
                      image: DecorationImage(
                          image: NetworkImage(
                            "${AppConstants.baseUrl}${article.img}",
                          ),
                          fit: BoxFit.fill)),
                  child: const SizedBox()),
            Row(children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        article.title ?? '',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      HtmlWidget( article.name ?? ''),


                    ],
                  ),
                ),
              ),
            ]),
          ],
        ),
      ),
    );
  }
}
