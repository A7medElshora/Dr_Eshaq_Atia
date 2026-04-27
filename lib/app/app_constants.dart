import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../main.dart';
import '../pick_appointment/cubits/login_cubit/login_cubit.dart';
import '../pick_appointment/cubits/reservation_cubit/reservation_cubit.dart';
import '../pick_appointment/models/reservation_details_model.dart';
import '../pick_appointment/models/user_model/user_model.dart';

class AppConstants {
  static Color mainColor = const Color(0xffE76A24);
  static Color backGroundCardsColor = const Color(0xfff5f5f5);
  static Color blueColor = const Color(0xff1479BE);
  static Color lightBlueColor = const Color(0xff63B5ED);
  // static String baseUrlForAPIs = 'http://tabibsoft.ddns.net:1221/webapi/';
  // static String baseUrl = 'http://tabibsoft.ddns.net:1221';

  static String baseUrlForAPIs = 'https://isaacatia.ddns.net:44300/webapi/';
  static String baseUrl = 'https://isaacatia.ddns.net:44300/webapi';
  static String? mainFontFamily = 'cairo';


  

  static Future<UserModel> showUsersDialog(
      BuildContext context, List<UserModel> users) async {
    UserModel? user;
    await showGeneralDialog(
      context: context,
      barrierDismissible: false,
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
      transitionDuration: const Duration(milliseconds: 500),
      pageBuilder: (BuildContext context, Animation<double> animation,
          Animation<double> secondaryAnimation) {
        return Scaffold(
          backgroundColor: Colors.transparent,
          body: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Align(
                alignment: Alignment.center,
                child: Container(
                  padding: const EdgeInsets.all(10),
                  width: MediaQuery.sizeOf(context).width * 0.9,
                  height: 200,
                  decoration: BoxDecoration(
                      color: backGroundCardsColor,
                      borderRadius:
                          const BorderRadius.all(Radius.circular(15))),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: users
                          .map(
                            (u) => InkWell(
                              onTap: () {
                                user = u;
                                Navigator.pop(context);
                              },
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                width: MediaQuery.sizeOf(context).width * 0.9,
                                decoration: BoxDecoration(
                                    border: Border(
                                  bottom: BorderSide(
                                    color: mainColor,
                                    width: 1,
                                  ),
                                )),
                                child: Row(
                                  children: [
                                    Text(u.name),
                                  ],
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
    return user!;
  }

  static openToasterForSuccess(String msg) {
    Fluttertoast.showToast(
        msg: msg,
        backgroundColor: Colors.green,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.TOP,
        timeInSecForIosWeb: 1,
        textColor: Colors.white,
        fontSize: 16.0);
  }

  static openToasterForFailure(String msg) {
    Fluttertoast.showToast(
        msg: msg,
        backgroundColor: Colors.red,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.TOP,
        timeInSecForIosWeb: 1,
        textColor: Colors.white,
        fontSize: 16.0);
  }

  static openAppBottomSheet({required void Function() onPressLogOut}) {
    showModalBottomSheet(
      context: navigatorKey.currentState!.context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(25.0),
        ),
      ),
      builder: (context) {
        return const SizedBox();
      },
    );
  }

  static Widget loader = Center(
    child: CircularProgressIndicator(
      color: mainColor,
    ),
  );

  static showQuestionnaireDialog(
      {required BuildContext context,
      required String message,
      void Function()? onPressedYes}) async {
    await showGeneralDialog(
      context: context,
      barrierDismissible: false,
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
      transitionDuration: const Duration(milliseconds: 500),
      pageBuilder: (BuildContext context, Animation<double> animation,
          Animation<double> secondaryAnimation) {
        return PopScope(
          canPop: false,
          child: Scaffold(
            backgroundColor: Colors.transparent,
            body: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Align(
                  alignment: Alignment.center,
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    width: MediaQuery.sizeOf(context).width * 0.9,
                    height: 200,
                    decoration: BoxDecoration(
                        color: backGroundCardsColor,
                        borderRadius:
                            const BorderRadius.all(Radius.circular(15))),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text(
                          message,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'cairo'),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: mainColor,
                              ),
                              onPressed: onPressedYes,
                              child: const Text(
                                'نعم',
                                style: TextStyle(
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: const Text(
                                'لا',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 20,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static showLoadingDialog(BuildContext context) {
    showGeneralDialog(
      context: context,
      barrierDismissible: false,
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
      transitionDuration: const Duration(milliseconds: 500),
      pageBuilder: (BuildContext context, Animation<double> animation,
          Animation<double> secondaryAnimation) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [AppConstants.loader],
        );
      },
    );
  }

  static Future<dynamic> showLoginDialog(BuildContext context,
      {void Function()? whenDone}) async {
    return await showDialog(
        context: context,
        barrierDismissible: true,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text(
              'تسجيل الدخول',
              style: TextStyle(fontFamily: 'cairo'),
            ),
            titleTextStyle: const TextStyle(
              color: Color(0xffd3513c),
              fontSize: 20,
            ),
            content: Form(
              key: LoginCubit.get(context).formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextFormField(
                      controller: LoginCubit.get(context).userNameController,
                      validator: (v) {
                        if (v!.isEmpty) {
                          return 'من فضلك أدخل اسم المستخدم';
                        }
                        return null;
                      },
                      autocorrect: true,
                      enableSuggestions: true,
                      decoration: InputDecoration(
                        prefixIcon: Icon(
                          Icons.person,
                          color: AppConstants.blueColor,
                        ),
                        hintText: 'اسم المستخدم',
                        fillColor: Colors.white,
                        focusedBorder: OutlineInputBorder(
                          borderSide:
                              const BorderSide(color: Colors.white, width: 2.0),
                          borderRadius: BorderRadius.circular(15.0),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextFormField(
                      controller: LoginCubit.get(context).passwordController,
                      validator: (v) {
                        if (v!.isEmpty) {
                          return 'من فضلك أدخل كلمة المرور';
                        }
                        return null;
                      },
                      obscureText: true,
                      decoration: InputDecoration(
                        prefixIcon: Icon(
                          Icons.lock,
                          color: AppConstants.blueColor,
                        ),
                        hintText: 'كلمة المرور',
                        focusedBorder: OutlineInputBorder(
                          borderSide:
                              const BorderSide(color: Colors.white, width: 2.0),
                          borderRadius: BorderRadius.circular(15.0),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            actionsAlignment: MainAxisAlignment.spaceEvenly,
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(20.0))),
            actions: [
              ElevatedButton(
                onPressed: () {
                  LoginCubit.get(context).checkIfFormValid(whenDone: whenDone);
                },
                style: ElevatedButton.styleFrom(
                    backgroundColor: AppConstants.mainColor,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10))),
                child: const Text(
                  "دخول",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: () =>
                    Navigator.of(context, rootNavigator: true).pop(),
                style: ElevatedButton.styleFrom(
                    backgroundColor: AppConstants.blueColor,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10))),
                child: const Text(
                  "إلغاء",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                  ),
                ),
              ),
            ],
          );
        });
  }

  static Future<dynamic> confirmTheReservation(
      List<ReservationDetailsModel> reservationDetailsList) async {
    BuildContext ctx = navigatorKey.currentState!.context;
    return await showDialog(
      context: navigatorKey.currentContext!,
      barrierDismissible: false,
      builder: (_) {
        return AlertDialog(
          title: reservationDetailsList.isNotEmpty
              ? Column(
                  children: [
                    const Text(
                      'هل تريد تأكيد الحجز  ؟',
                      style: TextStyle(fontFamily: 'cairo', fontSize: 12),
                    ),
                    Text(
                      '  اليوم المتوقع: ${reservationDetailsList[0].date}',
                      style: const TextStyle(fontFamily: 'cairo', fontSize: 12),
                    ),
                    Text(
                      '  الوقت المتوقع: ${reservationDetailsList[0].timeName}',
                      style: const TextStyle(fontFamily: 'cairo', fontSize: 12),
                    ),
                    Text(
                      '  ترتيبك: ${reservationDetailsList[0].sorting}',
                      style: const TextStyle(fontFamily: 'cairo', fontSize: 12),
                    ),
                  ],
                )
              : const Center(
                  child: Text('لا توجد مواعيد متاحة اليوم ..'),
                ),
          titleTextStyle: const TextStyle(
            color: Color(0xff000000),
            fontSize: 20,
          ),
          actionsAlignment: MainAxisAlignment.spaceEvenly,
          actions: [
            if (reservationDetailsList.isNotEmpty)
              ElevatedButton(
                onPressed: () {
                  ReservationCubit.get(ctx).confirmReservation(
                    date: reservationDetailsList[0].date,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppConstants.blueColor,
                  padding: const EdgeInsets.all(6),
                ),
                child: const Text(
                  "نعم",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                  ),
                ),
              ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(_);
                Navigator.pop(_);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppConstants.mainColor,
                padding: const EdgeInsets.all(6),
              ),
              child: Text(
                reservationDetailsList.isNotEmpty ? "لا" : "حسنا",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                ),
              ),
            ),
          ],
          shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(32.0))),
        );
      },
    );
  }
}
