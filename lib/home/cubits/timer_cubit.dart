//
// import 'package:flutter/Material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import '../../main.dart';
// import '../../profile/controllers/timer_notifier.dart';
// import '../controllers/reservations_controller.dart';
//
// part 'timer_state.dart';
//
// class TimerCubit extends Cubit<TimerState> {
//   TimerCubit() : super(TimerInitial());
//
//   static TimerCubit get(BuildContext context,) =>
//       BlocProvider.of<TimerCubit>(
//         context,
//       );
//
//   // getReservationsForTimer() async {
//   //
//   //   emit(TimerLoading());
//   //   SharedPreferences s = await SharedPreferences.getInstance();
//   //   var userName = s.getString('userName');
//   //   var password = s.getString('password');
//   //   ReservationsController reservationController = ReservationsController();
//   //   await reservationController.getReservations(userName!, password!);
//   //   if (reservationController.reservationProcess) {
//   //
//   //     if (reservationController.hasReservations) {
//   //
//   //
//   //       timerDate = reservationController.reservations[0]['date'];
//   //       timerTime = reservationController.reservations[0]['time_name'];
//   //
//   //       setDataToTimerNotifier(timerDate, timerTime);
//   //       emit(TimerSuccess(
//   //           timeName: reservationController.reservations[0]['time_name'],
//   //           date: reservationController.reservations[0]['date']));
//   //     }
//   //   } else {
//   //     emit(TimerFailure());
//   //   }
//   // }
//   //
//   // setDataToTimerNotifier(String timerDate, String timerTime) {
//   //   TimerNotifier.get(navigatorKey.currentState!.context, listen: false)
//   //       .setData(timerDate, timerTime);
//   // }
//
//   String timerDate = '';
//   String timerTime = '';
// // late Timer _timer;
// // String countTime = '00:00:00:00';
// //
// // DateTime getTime() {
// //   String date = timerDate;
// //   String year = date.split('/')[2];
// //   String month = date.split('/')[1];
// //   String day = date.split('/')[0];
// //
// //   final dateInMilli = DateTime.parse('$year-$month-$day $timerTime');
// //
// //   return dateInMilli;
// // }
// //
// // void initialProcess() {
// //   _timer = Timer.periodic(const Duration(seconds: 1), (timer) {});
// // }
// //
// // String splitTime() {
// //   countTime = CountDown().timeLeft(
// //     getTime(),
// //     '00:00:00:00',
// //     'days',
// //     'hours',
// //     'minutes',
// //     'seconds',
// //     'd',
// //     'h',
// //     'm',
// //     's',
// //   );
// //
// //   if (countTime.contains('days')) {
// //     //N days N hours N minutes N seconds
// //     String days = countTime.split('days')[0].padLeft(2, '0');
// //
// //     String hours =
// //         countTime.split('hours')[0].split('days')[1].padLeft(2, '0');
// //
// //     String minutes =
// //         countTime.split('minutes')[0].split('hours')[1].padLeft(2, '0');
// //
// //     String seconds =
// //         countTime.split('minutes')[1].split('seconds')[0].padLeft(2, '0');
// //
// //     return "$days:$hours:$minutes:$seconds";
// //   } else if (countTime.contains('hours') && !countTime.contains('days')) {
// //     String days = '00';
// //     String hours = countTime.split('hours')[0].padLeft(2, '0');
// //
// //     String minutes =
// //         countTime.split('minutes')[0].split('hours')[1].padLeft(2, '0');
// //
// //     String seconds =
// //         countTime.split('minutes')[1].split('seconds')[0].padLeft(2, '0');
// //
// //     return "$days:$hours:$minutes:$seconds";
// //   } else if (countTime.contains('minutes') &&
// //       !countTime.contains('hours') &&
// //       !countTime.contains('days')) {
// //     String days = '00';
// //     String hours = '00';
// //     String minutes = countTime.split('minutes')[0].padLeft(2, '0');
// //     String seconds =
// //         countTime.split('minutes')[1].split('seconds')[0].padLeft(2, '0');
// //     return "$days:$hours:$minutes:$seconds";
// //   } else if (countTime.contains('seconds') &&
// //       !countTime.contains('minutes') &&
// //       !countTime.contains('hours') &&
// //       !countTime.contains('days')) {
// //     String days = '00';
// //     String hours = '00';
// //     String minutes = '00';
// //     String seconds = countTime.split('seconds')[0].padLeft(2, '0');
// //     return "$days:$hours:$minutes:$seconds";
// //   } else {
// //     if (FullAppController.get(navigatorKey.currentState!.context,
// //                 listen: false)
// //             .currentUser !=
// //         null) _timer.cancel();
// //     String days = '00';
// //     String hours = '00';
// //     String minutes = '00';
// //     String seconds = '00';
// //     return "$days:$hours:$minutes:$seconds";
// //   }
// // }
// }
