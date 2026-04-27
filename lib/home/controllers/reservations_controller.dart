import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../app/app_constants.dart';
import '../models/reservation_data_model.dart';

class ReservationsController {
  List<ReservationDataModel> reservations = [];
  bool reservationProcess = false;

  Future<void> getReservations() async {
    SharedPreferences s = await SharedPreferences.getInstance();
    String? username= s.getString('userName');
    String? password= s.getString('password');

    final String url =
        '${AppConstants
        .baseUrlForAPIs}reservations/get_reservation?user_name=$username&pass=$password';
    final uri = Uri.parse(url);
    try {
      final response = await http.get(uri);
        // print(response.statusCode);
      if (response.statusCode == 200) {
        reservationProcess = true;
        var jd = jsonDecode(response.body) as List;
        reservations = jd.map((e) => ReservationDataModel.fromJson(e)).toList();
      } else {
        reservationProcess = false;
      }
    } on SocketException {
      AppConstants.openToasterForFailure('تأكد من الاتصال بالانترنت');
    } catch (e) {
      rethrow;
    }
  }
  clearData(){
    reservations = [];
  }

}
