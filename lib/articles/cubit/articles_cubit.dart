import 'package:flutter/Material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../controllers/articles_controller.dart';
import '../models/article_model.dart';

part 'articles_state.dart';

class ArticlesCubit extends Cubit<ArticlesState> {
  ArticlesCubit() : super(ArticlesInitial());

  static ArticlesCubit get(BuildContext context) =>
      BlocProvider.of<ArticlesCubit>(context);

  getArticles() async {
    emit(ArticlesLoading());
    ArticlesController articlesController = ArticlesController();
    await articlesController.getArticles();
    if (articlesController.getArticlesSuccess) {
      emit(ArticlesSuccess(articles: articlesController.articles));
    } else {
      emit(ArticlesFailure());
    }
  }
}
