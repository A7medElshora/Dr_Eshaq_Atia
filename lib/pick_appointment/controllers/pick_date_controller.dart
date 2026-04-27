import 'package:flutter/Material.dart';
import 'package:provider/provider.dart';
import '../../app/app_constants.dart';
import '../../main.dart';
import '../cubits/reservation_cubit/reservation_cubit.dart';


class PickDateController extends ChangeNotifier {
  static PickDateController get(BuildContext context,
      {bool listen = true}) =>
      Provider.of<PickDateController>(context, listen: listen);

  int currentIndex=0;

  setIndex(int? index, BuildContext context) {
    if (currentIndex == index) return;
    currentIndex = index!;

    notifyListeners();



  }

  static Future<dynamic> confirm(String date, BuildContext ctx) async {
    return await showDialog(
        context: navigatorKey.currentContext!,
        barrierDismissible: false,
        builder: (_) {
          return AlertDialog(
            title: const Text(
              'هل تريد الحجز في هذا اليوم ؟',
              style: TextStyle(fontFamily: 'cairo'),
            ),
            titleTextStyle: const TextStyle(
              color: Color(0xff000000),
              fontSize: 20,
            ),
            actionsAlignment: MainAxisAlignment.spaceEvenly,
            actions: [
              ElevatedButton(
                onPressed: () {
                  ReservationCubit.get(ctx).confirmReservation(
                    date: date,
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
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppConstants.mainColor,
                  padding: const EdgeInsets.all(6),
                ),
                child: const Text(
                  "لا",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                  ),
                ),
              ),
            ],
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(32.0))),
          );
        });
  }

  static String dateFormatted(String date) {
    List<String> dateAsList = date.split('-');
    List<String> reversedDateList = dateAsList.reversed.toList();

    // String dateWithNewFormat = date.replaceAll('-', '/');
    // List<String> dateAsList = dateWithNewFormat.split('');
    // List<String> reversedDate = dateAsList.reversed.toList();
    String formattedDate = reversedDateList.join('/');

    return formattedDate;
  }

  // getTheRightDate(BuildContext context) {
  //   if (currentIndex == 0) {
  //     // GetTimesCubit.get(context, listen: false).getTimes();
  //     GetTimesCubit.get(context,listen: false).changeDate(0);
  //   }
  //   if (currentIndex == 1) {
  //     // GetTimesCubit.get(context, listen: false).getTimes();
  //     GetTimesCubit.get(context,listen: false).changeDate();
  //   }
  //   if (currentIndex == 2) {
  //     // GetTimesCubit.get(context, listen: false).getTimes();
  //     GetTimesCubit.get(context,listen: false).changeDate();
  //   }
  // }
}
