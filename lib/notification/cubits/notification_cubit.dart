import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../controllers/notification_controller.dart';
import '../models/notification_model.dart';

part 'notification_state.dart';

class NotificationCubit extends Cubit<NotificationState> {
  NotificationCubit() : super(NotificationInitial());

  static NotificationCubit get(BuildContext context) =>
      BlocProvider.of<NotificationCubit>(context);
  List<NotificationModel> notificationList = [];

  getNotification() async {
    emit(NotificationLoading());
    NotificationController notificationController = NotificationController();
    await notificationController.getNotification();
    if (notificationController.getNotificationSuccess) {
      emit(NotificationSuccess(
          notificationList: notificationController.notificationList));
    } else {
      emit(NotificationFailure());
    }
  }
}
