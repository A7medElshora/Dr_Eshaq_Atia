
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../app/app_constants.dart';
import '../../app/components/custom_title.dart';
import '../../articles/articles_details.dart';
import '../cubits/latest_updates/latest_updates_cubit.dart';
import 'latest_updates_card.dart';


class LatestUpdatesList extends StatelessWidget {
  const LatestUpdatesList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LatestUpdatesCubit, LatestUpdatesState>(
      builder: (context, state) {
        if (state is LatestUpdatesLoading) {
          AppConstants.loader;
          return const SizedBox();
        } else if (state is LatestUpdatesSuccess) {

          if (state.latestArticles.isNotEmpty) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 const CustomTitle(
                  title: 'اخر التحديثات',
                ),
                SizedBox(
                  height: 180,
                  child: ListView.builder(
                    itemCount: state.latestArticles.length,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) => InkWell(
                      onTap: () {

                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => ArticleDetails(
                                  article: state.latestArticles[index],
                                )));
                      },
                      child: LatestUpdatesCard(
                          title: state.latestArticles[index].title,
                          subTitle: state.latestArticles[index].name,
                          imgName: state.latestArticles[index].img,),
                    ),
                  ),
                ),
              ],
            );
          } else {
            return const Center(
              child: Text('لا يوجد مقالات حاليا'),
            );
          }
        } else if (state is LatestUpdatesFailure) {
          AppConstants.openToasterForFailure(
              'حدث خطأ . الرجاء المحاولة مرة اخرى');
          return
          const SizedBox();
          // );
        } else {
          LatestUpdatesCubit.get(context).getLatestArticles();
          return const SizedBox();
        }
      },
    );
  }
}
