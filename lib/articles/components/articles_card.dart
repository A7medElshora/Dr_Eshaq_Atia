import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';

import '../../app/app_constants.dart';
import '../../app/components/custom_network_image.dart';
import '../articles_details.dart';
import '../models/article_model.dart';

class ArticlesCard extends StatelessWidget {
  final ArticleModel article;

  const ArticlesCard({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => ArticleDetails(article: article)));
      },
      child: Container(
        width: MediaQuery.sizeOf(context).width,
        padding: const EdgeInsets.all(10),
        margin: const EdgeInsets.all(15),
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
          color: AppConstants.backGroundCardsColor,
          borderRadius: const BorderRadius.all(Radius.circular(20)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              // width: MediaQuery
              //     .sizeOf(context)
              //     .width * 0.58,
                margin: const EdgeInsets.only(bottom: 5),
                clipBehavior: Clip.hardEdge,
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(
                    Radius.circular(10),
                  ),
                ),
                child: CustomNetworkImage(
                  imageName: article.img,
                )),
            Text(
              article.title ?? '',
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 11,
                color: Color(0xff263238),
                fontWeight: FontWeight.w800,
              ),
            ),
            HtmlWidget( article.name ?? ''),
            // Text(
            //   article.name ?? '',
            //   textAlign: TextAlign.right,
            //   maxLines: 2,
            //   overflow: TextOverflow.ellipsis,
            //   style: const TextStyle(
            //     color: Color(0xff263238),
            //     fontSize: 9,
            //     fontWeight: FontWeight.bold,
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
