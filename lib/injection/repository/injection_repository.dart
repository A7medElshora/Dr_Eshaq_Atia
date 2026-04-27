import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../app/app_constants.dart';
import '../models/VaccinationModel.dart';

class InjectionRepository {
  bool getInjectionsSuccess = false;
  List<VaccinationModel>  injections=[];

  Future<void> getChildInjections(int patientId) async {
    String url =
        "${AppConstants.baseUrlForAPIs}Vaccinationdata/get_vaccination?patient_id=$patientId";
    final uri = Uri.parse(url);
    try {
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        getInjectionsSuccess = true;
        var jd = jsonDecode(response.body) as List;
        injections = jd.map((e) => VaccinationModel.fromJson(e)).toList();
      } else {
        getInjectionsSuccess = false;
      }
    } catch (e) {
      rethrow;
    }
  }
}
