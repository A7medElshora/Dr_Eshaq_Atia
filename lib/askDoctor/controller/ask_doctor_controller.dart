import 'dart:convert';
import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;

import '../../app/app_constants.dart';
import '../../main.dart';
import '../cubit/chat_cubit/chat_cubit.dart';
import '../cubit/img_prev_cubit/img_prev_cubit.dart';

class AskDoctorController {
  dynamic chatMessages = [];
  bool getChatProcess = false;
  bool getChat = false;

  Future<void> getChatMessages(int patientId) async {
    final url =
        '${AppConstants.baseUrlForAPIs}chat/get_chat?patient_id=$patientId';
    final uri = Uri.parse(url);

    try {
      final response = await http.get(uri);
      if (response.statusCode == 200 || response.statusCode == 201) {
        getChatProcess = true;
        var jd = jsonDecode(response.body);
        if (jd.length > 0) {
          getChat = true;
          chatMessages = jd;
        } else {
          getChat = false;
        }
      } else {
        getChatProcess = false;
      }
    }on SocketException {
      AppConstants.openToasterForFailure('تأكد من الاتصال بالانترنت');
    }  catch (e) {
      rethrow;
    }
  }

  bool messageSent = false;

  Future<void> sendMessage(int patientId, String message) async {
    final key = await FirebaseMessaging.instance.getToken();
    final url =
        '${AppConstants.baseUrlForAPIs}chat/add_msg?patient_id=$patientId&msg=$message&key=$key';
    final uri = Uri.parse(url);

    try {
      final response = await http.get(uri);
      if (response.statusCode == 200 || response.statusCode == 201) {
        var jd = jsonDecode(response.body);
        if (jd[0]['status'] == "True") {
          messageSent = true;
        } else {
          messageSent = false;
        }
      } else {
        messageSent = false;
      }
    }on SocketException {
      AppConstants.openToasterForFailure('تأكد من الاتصال بالانترنت');
    }  catch (e) {
      rethrow;
    }
  }

  bool fileUploaded = false;

  Future<void> sendFile(
      dynamic myFiles, int patientId, BuildContext context) async {
    final key = await FirebaseMessaging.instance.getToken();
    String url =
        '${AppConstants.baseUrlForAPIs}chat/up_file?patient_id=$patientId&key=$key';
    final uri = Uri.parse(url);

    for (var e in myFiles) {
      var request = http.MultipartRequest('POST', uri);
      request.files.add(await http.MultipartFile.fromPath('img', e.path));
      var r = await request.send();
      if (r.statusCode == 200 || r.statusCode == 201) {
        fileUploaded = true;
        reloadChat(patientId);
      }
    }
    clearData();
  }

  reloadChat(int patientId) {
    ChatCubit.get(navigatorKey.currentState!.context).reloadingChat(patientId);
  }

  clearData() {
    ChatCubit.get(navigatorKey.currentState!.context).images = [];
    ImgPrevCubit.get(navigatorKey.currentState!.context).initial();
  }
}
