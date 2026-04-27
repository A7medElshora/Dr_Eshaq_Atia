import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../app/app_constants.dart';
import '../app/components/custom_scaffold.dart';
import 'components/articles_list.dart';
import 'cubit/articles_cubit.dart';
import 'models/article_model.dart';

class ArticlesScreen extends StatefulWidget {
  const ArticlesScreen({super.key});

  @override
  State<ArticlesScreen> createState() => _ArticlesScreenState();
}

class _ArticlesScreenState extends State<ArticlesScreen> {
  @override
  void initState() {
    ArticlesCubit.get(context).getArticles();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
        appBarTitle: 'المقالات',
        body: BlocBuilder<ArticlesCubit, ArticlesState>(
          builder: (context, state) {
            if (state is ArticlesLoading) {
              return AppConstants.loader;
            } else if (state is ArticlesSuccess) {
              List<ArticleModel> articlesList =
                  state.articles.reversed.toList();
              return ArticlesList(
                articles: articlesList,
              );
            } else if (state is ArticlesFailure) {
              AppConstants.openToasterForFailure('حدث خطأ حاول مرة اخرى');
              return Align(
                alignment: Alignment.center,
                child: IconButton(
                  onPressed: () {
                    ArticlesCubit.get(context).getArticles();
                  },
                  icon: const Icon(
                    Icons.restart_alt,
                    size: 40,
                  ),
                ),
              );
            } else {
              ArticlesCubit.get(context).getArticles();
              return const SizedBox();
            }
          },
        ));
  }
}
