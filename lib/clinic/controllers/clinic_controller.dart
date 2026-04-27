import 'dart:convert';
import 'dart:io';


import 'package:http/http.dart' as http;

import '../../app/app_constants.dart';
import '../models/clinic_model.dart';

class ClinicController {
  bool getContentSuccess = false;
  late List <ClinicModel> clinicContent;

  Future<void> getClinicData() async {

    try {
      String url =
          '${AppConstants
          .baseUrlForAPIs}clinic_system_service/get_clinic_system_content';

      final uri = Uri.parse(url);
      var response = await http.get(uri);

      if (response.statusCode == 200 || response.statusCode == 201) {
        getContentSuccess = true;
        var jd = jsonDecode(response.body) as List;

       clinicContent = (jd.map((e) => ClinicModel.fromJson(e)).toList());

      } else {
        getContentSuccess = false;
      }
    } on SocketException {
      AppConstants.openToasterForFailure('check your internet connection');
    } catch (e) {
      rethrow;
    }
  }
}
