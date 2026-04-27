part of 'notification_cubit.dart';

abstract class NotificationState extends Equatable {
  const NotificationState();
}

class NotificationInitial extends NotificationState {
  @override
  List<Object> get props => [];
}

class NotificationLoading extends NotificationState {
  @override
  List<Object> get props => [];
}

class NotificationSuccess extends NotificationState {
  final List<NotificationModel> notificationList;

  const NotificationSuccess({required this.notificationList});

  @override
  List<Object> get props => [];
}

class NotificationFailure extends NotificationState {
  @override
  List<Object> get props => [];
}
