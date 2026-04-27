part of 'latest_updates_cubit.dart';

@immutable
abstract class LatestUpdatesState {}

class LatestUpdatesInitial extends LatestUpdatesState {}

class LatestUpdatesLoading extends LatestUpdatesState {}

class LatestUpdatesSuccess extends LatestUpdatesState {
  final List<ArticleModel> latestArticles;

  LatestUpdatesSuccess({required this.latestArticles});

}

class LatestUpdatesFailure extends LatestUpdatesState {}
