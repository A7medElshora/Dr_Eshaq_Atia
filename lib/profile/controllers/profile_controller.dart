import 'dart:convert';
import 'dart:io';
import 'package:dr_eshaq_atia/profile/models/profile_model.dart';
import 'package:http/http.dart' as http;

import '../../app/app_constants.dart';

class ProfileController {
  bool getProfileDataSuccess = false;
  late ProfileModel userData;

  Future<void> selectedUserData(int? id) async {
    String url =
        "${AppConstants.baseUrlForAPIs}get_profile/get_info?file_id=$id";
    final uri = Uri.parse(url);
    try {
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        getProfileDataSuccess = true;
        var jd = jsonDecode(response.body);

        userData =  ProfileModel.fromJson(jd);


      } else {
        getProfileDataSuccess = false;
      }
    }on SocketException {
      AppConstants.openToasterForFailure('تأكد من الاتصال بالانترنت');
    }  catch (e) {
      rethrow;
    }

  }
}
