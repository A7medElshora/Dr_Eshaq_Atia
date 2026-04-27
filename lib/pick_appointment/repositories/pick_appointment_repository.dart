import 'dart:convert';
import 'dart:io';
import 'package:dr_eshaq_atia/app/controllers/full_app_controller.dart';
import 'package:dr_eshaq_atia/pick_appointment/models/reservation_details_model.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:http/http.dart' as http;
import '../../app/app_constants.dart';
import '../models/user_model/user_model.dart';

class PickAppointmentRepository {
  bool log = false;
  bool loginSuccess = false;
  List<UserModel> users = [];

  Future<void> sendDeviceId(String patientId, String? deviceId) async {
    String url =
        "${AppConstants.baseUrlForAPIs}set_patient_key/add_patient_key?patient_id=$patientId&key=$deviceId";
    final uri = Uri.parse(url);
    try {
      await http.get(uri);
    } on SocketException {
      AppConstants.openToasterForFailure('check your internet connection');
    } catch (e) {
      rethrow;
    }
  }

  Future<void> login(
      {required String userName, required String password}) async {
    String url =
        "${AppConstants.baseUrlForAPIs}login/CheckUser?user_name=$userName&pass=$password";
    final key = await FirebaseMessaging.instance.getToken();
    final uri = Uri.parse(url);
    try {
      final response = await http.get(
        uri,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        var jd = jsonDecode(response.body) as List;

        users = jd.map((e) => UserModel.fromJson(e)).toList();

        if (users.isEmpty) {
          loginSuccess = false;
        } else {
          loginSuccess = true;
          await FullAppController.storeUserNameAndPassword(
              userName, password, users[0].name, users[0].id);

             await sendDeviceId(users[0].id.toString(), key);

        }
      } else {
        loginSuccess = false;
      }
    } on SocketException {
      AppConstants.openToasterForFailure('تأكد من الاتصال بالإنترنت');
    } catch (e) {
      rethrow;
    }
  }

  // List<TimesModel> times = [];
  // bool getTimesProcessSuccess = false;
  // bool getTimes = false;
  //
  // Future<void> getTimesData(String day) async {
  //   String url =
  //       "${AppConstants.baseUrlForAPIs}reservations/reservation_time?date=$day";
  //
  //   final uri = Uri.parse(url);
  //   try {
  //     final response = await http.get(
  //       uri,
  //     );
  //
  //     if (response.statusCode == 200) {
  //       getTimesProcessSuccess = true;
  //       var jd = jsonDecode(response.body) as List;
  //
  //      times = jd.map((e) => TimesModel.fromJson(e)).toList();
  //     } else {
  //       getTimesProcessSuccess = false;
  //     }
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  bool res = false;
  bool confirmReservationSuccess = false;
  String message = '';
  String expDateTime = '';
  String turn = '';

  Future<void> confirmReservation(
      String date,
      int userId,
      ) async {
    String url =

        '${AppConstants.baseUrlForAPIs}reservations/ReservationOnAttend?patId=$userId&revsDate=$date&price=0';


    final uri = Uri.parse(url);
    try {
      final response = await http.get(uri);
      if (response.statusCode == 200) {
        confirmReservationSuccess = true;
        var jsonData = jsonDecode(response.body);
        if (jsonData[0]['status']) {
          res = true;
          turn = jsonData[0]['resvId'];
          expDateTime = jsonData[0]['expTime'];
        } else {
          res = false;
          message = jsonData[0]['message'];
        }
      } else {
        confirmReservationSuccess = false;
      }
    }on SocketException {
      AppConstants.openToasterForFailure('تأكد من الاتصال بالانترنت');
    }  catch (e) {
      rethrow;
    }
  }
  bool reservationSuccess = false;
  // String expectedTime = '';
  // String expectedDate = '';
  // String sort = '';
  // String patientName = '';
  // String currentSort = '';

  List<ReservationDetailsModel> reservationDetailsList = [];
  Future<void> reservation(
      String date,

      ) async {
    String url =

        '${AppConstants.baseUrlForAPIs}reservations/get_next_reservetion?reserv_date=$date';


    final uri = Uri.parse(url);
    try {
      final response = await http.get(uri);
      if (response.statusCode == 200) {
        reservationSuccess = true;
        var jd = jsonDecode(response.body)as List ;
        reservationDetailsList = jd.map((e) => ReservationDetailsModel.fromJson(e)).toList();

          // expectedTime = jd[0]['time_name'];
          // expectedDate = jd[0]['date'];
          // sort = jd[0]['sorting'];
          // currentSort = jd[0]['current_sort'];
          // patientName = jd[0]['p_name'];

      } else {
        reservationSuccess = false;
      }
    }on SocketException {
      AppConstants.openToasterForFailure('تأكد من الاتصال بالانترنت');
    }  catch (e) {
      rethrow;
    }
  }
}
