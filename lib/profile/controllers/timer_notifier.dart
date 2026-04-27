// import 'dart:async';
//
// import 'package:date_count_down/countdown.dart';
// import 'package:flutter/Material.dart';
// import 'package:provider/provider.dart';
//
// import '../../app/controllers/full_app_controller.dart';
// import '../../main.dart';
//
// class TimerNotifier extends ChangeNotifier {
//   static TimerNotifier get(BuildContext context, {bool listen = true}) =>
//       Provider.of<TimerNotifier>(context, listen: listen);
//
//   setData(String timerDate, String timerTime) {
//     this.timerDate = timerDate;
//     this.timerTime = timerTime;
//     timeToDisplay = '00:00:00:00';
//     initialProcess();
//     notifyListeners();
//   }
//
//   String timerDate = '';
//   String timerTime = '';
//   Timer? _timer;
//   String countTime = '00:00:00:00';
//
//   DateTime getTime() {
//     String date = timerDate;
//     String year = date.split('/')[2];
//     String month = date.split('/')[1];
//     String day = date.split('/')[0];
//
//     final dateInMilli = DateTime.parse('$year-$month-$day $timerTime');
//
//     return dateInMilli;
//   }
//
//   void initialProcess() {
//     _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
//       splitTime();
//     });
//   }
//
//   stopTimer() {
//     if (_timer != null) {
//       _timer!.cancel();
//     }
//   }
//
//   String timeToDisplay = '';
//
//   splitTime() {
//     countTime = CountDown().timeLeft(
//       getTime(),
//       '00:00:00:00',
//       'days',
//       'hours',
//       'minutes',
//       'seconds',
//       'd',
//       'h',
//       'm',
//       's',
//     );
//
//     if (countTime.contains('days')) {
//       //N days N hours N minutes N seconds
//       String days = countTime.split('days')[0].padLeft(2, '0');
//
//       String hours =
//           countTime.split('hours')[0].split('days')[1].padLeft(2, '0');
//
//       String minutes =
//           countTime.split('minutes')[0].split('hours')[1].padLeft(2, '0');
//
//       String seconds =
//           countTime.split('minutes')[1].split('seconds')[0].padLeft(2, '0');
//       timeToDisplay = "$days:$hours:$minutes:$seconds";
//
//       // return "$days:$hours:$minutes:$seconds";
//     } else if (countTime.contains('hours') && !countTime.contains('days')) {
//       String days = '00';
//       String hours = countTime.split('hours')[0].padLeft(2, '0');
//
//       String minutes =
//           countTime.split('minutes')[0].split('hours')[1].padLeft(2, '0');
//
//       String seconds =
//           countTime.split('minutes')[1].split('seconds')[0].padLeft(2, '0');
//       timeToDisplay = "$days:$hours:$minutes:$seconds";
//       // return "$days:$hours:$minutes:$seconds";
//     } else if (countTime.contains('minutes') &&
//         !countTime.contains('hours') &&
//         !countTime.contains('days')) {
//       String days = '00';
//       String hours = '00';
//       String minutes = countTime.split('minutes')[0].padLeft(2, '0');
//       String seconds =
//           countTime.split('minutes')[1].split('seconds')[0].padLeft(2, '0');
//       return "$days:$hours:$minutes:$seconds";
//     } else if (countTime.contains('seconds') &&
//         !countTime.contains('minutes') &&
//         !countTime.contains('hours') &&
//         !countTime.contains('days')) {
//       String days = '00';
//       String hours = '00';
//       String minutes = '00';
//       String seconds = countTime.split('seconds')[0].padLeft(2, '0');
//       timeToDisplay = "$days:$hours:$minutes:$seconds";
//       // return "$days:$hours:$minutes:$seconds";
//     } else {
//       if (FullAppController.get(navigatorKey.currentState!.context,
//                   listen: false)
//               .currentUser !=
//           null) _timer!.cancel();
//       String days = '00';
//       String hours = '00';
//       String minutes = '00';
//       String seconds = '00';
//       timeToDisplay = "$days:$hours:$minutes:$seconds";
//       // return "$days:$hours:$minutes:$seconds";
//     }
//     notifyListeners();
//   }
// }
