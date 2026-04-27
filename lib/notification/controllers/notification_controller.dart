// import 'dart:convert';

import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../../app/app_constants.dart';
import '../models/notification_model.dart';

class NotificationController {
  bool getNotificationSuccess = false;
  List<NotificationModel> notificationList = [];

  Future<void> getNotification() async {
    try {
      String url = '${AppConstants.baseUrlForAPIs}notification/get_all';
      final uri = Uri.parse(url);
      var response = await http.get(uri);
      if (response.statusCode == 200 || response.statusCode == 201) {
        var jd = jsonDecode(response.body) as List;
        getNotificationSuccess = true;
        notificationList =
            jd.map((e) => NotificationModel.fromJson(e)).toList();
      } else {
        getNotificationSuccess = false;
      }
    } on SocketException {
      AppConstants.openToasterForFailure('خطأ في الاتصال بالانترنت');
      return;
    } catch (e) {
      rethrow;
    }
  }

// bool todayNProcess = false;
// bool hasNToday = false;
//
// Future<void> getTodayNotification() async {
//   String url =
//       '${AppConstants.baseUrlForAPIs}notification/today_notification';
//   final uri = Uri.parse(url);
//   try {
//     final response = await http.post(uri);
//     if (response.statusCode == 200) {
//       todayNProcess = true;
//       var jd = jsonDecode(response.body);
//       if (jd['status'] == 'true') {
//         hasNToday = true;
//       } else {
//         hasNToday = false;
//       }
//     } else {
//       todayNProcess = false;
//       await getTodayNotification();
//     }
//   } catch (e) {
//     await getTodayNotification();
//     rethrow;
//   }
// }
}
