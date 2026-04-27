import 'package:flutter/Material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../articles/models/article_model.dart';
import '../../controllers/latest_updates_controller.dart';

part 'latest_updates_state.dart';

class LatestUpdatesCubit extends Cubit<LatestUpdatesState> {
  LatestUpdatesCubit() : super(LatestUpdatesInitial());

  static LatestUpdatesCubit get(BuildContext context) =>
      BlocProvider.of<LatestUpdatesCubit>(context);

  getLatestArticles() async {
    emit(LatestUpdatesLoading());
    LatestUpdatesController articlesController = LatestUpdatesController();
    await articlesController.getLatestArticles();
    if (articlesController.getArticlesSuccess) {
      emit(LatestUpdatesSuccess(latestArticles: mapLatestArticlesToArticle(articlesController.articles)));
    } else {
      emit(LatestUpdatesFailure());
    }
  }

  List<ArticleModel> mapLatestArticlesToArticle(List<ArticleModel> latestArticles){
    List<ArticleModel> articles=[];
    for(ArticleModel l in latestArticles){
      articles.add(
          ArticleModel(
            id: l.id,
            name: l.name,
            title: l.title,
            img: l.img,
          )
      );
    }
    return articles;
  }


}
