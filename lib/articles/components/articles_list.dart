import 'package:flutter/material.dart';

import '../models/article_model.dart';
import 'articles_card.dart';

class ArticlesList extends StatelessWidget {
  final List<ArticleModel> articles;

  const ArticlesList({super.key, required this.articles});

  @override
  Widget build(BuildContext context) {
    return articles.isNotEmpty
        ? ListView.builder(
            itemCount: articles.length,
            itemBuilder: (context, index) => ArticlesCard(
              article: articles[index],
            ),
          )
        : const Center(
            child: Text(
              'لا يوجد مقالات حاليا',
              style: TextStyle(fontSize: 15),
            ),
          );
  }
}
