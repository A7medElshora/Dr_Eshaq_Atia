
import 'package:dr_eshaq_atia/home/home_page.dart';
import 'package:dr_eshaq_atia/pick_appointment/cubits/login_cubit/login_cubit.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../main.dart';
import '../../pick_appointment/models/user_model/user_model.dart';
import '../../pick_appointment/repositories/pick_appointment_repository.dart';
import '../app_constants.dart';

class FullAppController extends ChangeNotifier {
  static FullAppController get(BuildContext context, {bool listen = true}) =>
      Provider.of<FullAppController>(context, listen: listen);

  UserModel? currentUser;

  setCurrentUser(List<UserModel> users, void Function() whenLogged) async {
    currentUser = await AppConstants.showUsersDialog(
      navigatorKey.currentState!.context,
      users,
    );
    if (currentUser != null) {
      whenLogged();
      notifyListeners();
    }
  }

  setCurrentUserBackground(UserModel user){
    currentUser = user;
    notifyListeners();
  }
  // setUser(UserModel user, void Function() whenLogged) {
  //   currentUser = user;
  //   if (currentUser != null) {
  //     whenLogged();
  //   }
  //   notifyListeners();
  // }

  checkIfThereIsLocalName() async {
    AppConstants.showLoadingDialog(navigatorKey.currentContext!);
    SharedPreferences s = await SharedPreferences.getInstance();
    if (s.getString('name') != null) {
      var userName = s.getString('userName');
      var password = s.getString('password');
      if (userName != null && password != null) {
        PickAppointmentRepository pickAppointmentRepository =
        PickAppointmentRepository();
        await pickAppointmentRepository.login(
            userName: userName, password: password);

        currentUser= pickAppointmentRepository.users[0];
        // print('this is current user${currentUser}');
        notifyListeners();

      }
      closeLoader();
      //
      // await pickAppointmentRepository.login(
      //     userName: userName!, password: password!);
      //
      // setCurrentUser(pickAppointmentRepository.users, () {});
    }
  }

  check(
      BuildContext context,
      void Function() whenLogged, {
        void Function()? whenNotLogged,
        bool fromPickPage = false,
      }) async {
    if (!fromPickPage) {

      AppConstants.showLoadingDialog(context);

    }
    bool isLogged = await checkIfUserIsLogged();

    if (isLogged) {
      SharedPreferences s = await SharedPreferences.getInstance();
      var userName = s.getString('userName');
      var password = s.getString('password');
      PickAppointmentRepository pickAppointmentRepository =
      PickAppointmentRepository();
      await pickAppointmentRepository.login(
          userName: userName!, password: password!);
      if (!fromPickPage) {
        closeLoader();
      }
      setCurrentUser(pickAppointmentRepository.users, whenLogged);

    } else if (fromPickPage) {
      whenNotLogged!();
    } else {
      closeLoader();
      showLoginDialog(whenLogged);
    }

  }

  closeLoader() {
    Navigator.pop(navigatorKey.currentState!.context);
  }

  showLoginDialog(void Function()? whenLogged) async {
    await AppConstants.showLoginDialog(navigatorKey.currentState!.context,
        whenDone: whenLogged);
  }

  String? deviceId;

  static setDeviceId(String? deviceId) {
    deviceId = deviceId;
    debugPrint("from full app controller $deviceId");
    // notifyListeners();
  }

  static storeUserNameAndPassword(String userName, pass, name, int id) async {
    SharedPreferences s = await SharedPreferences.getInstance();
    s.setString('userName', userName);
    s.setString('password', pass);
    s.setString('name', name);
    s.setInt('id', id);
  }

  static removeUserNameAndPassword() async {
    AppConstants.loader;
    SharedPreferences s = await SharedPreferences.getInstance();
    s.remove('userName');
    s.remove('password');
    s.remove('userId');
    goBack();
  }

  static goBack() {
    Navigator.pop(navigatorKey.currentState!.context);
  }

  static Future<bool> checkIfUserIsLogged({bool backgroundLogin = false}) async {
    SharedPreferences s = await SharedPreferences.getInstance();
    var userName = s.getString('userName');
    var password = s.getString('password');
    if (userName == null && password == null) {
      return false;
    } else {
      if(backgroundLogin){
       await login(userName:userName!, password:password!);
      }
      return true;
    }
  }


   getAllUserData()async{
    await checkIfUserIsLogged(backgroundLogin: true);
    goToHomePage();
  }
  goToHomePage(){
    Navigator.pushReplacement(navigatorKey.currentState!.context, MaterialPageRoute(builder: (_)=>const HomePage()));
  }

  static login({required String userName , required String password}){
    LoginCubit.get(navigatorKey.currentState!.context).backGroundLogin(userName: userName, password: password);
  }
  logOut() async {
    currentUser = null;
    await removeUserNameAndPassword();
    AppConstants.openToasterForSuccess('تم تسجيل الخروج بنجاح');

    notifyListeners();

  }
}
