// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
//
// import '../../app/app_constants.dart';
// import '../../profile/controllers/timer_notifier.dart';
// import '../cubits/timer_cubit.dart';
//
// class AppointTimer extends StatefulWidget {
//   // final dynamic Function() updateReservation;
//   const AppointTimer({
//     Key? key,
//
//     // required this.updateReservation
//   }) : super(key: key);
//
//   @override
//   State<AppointTimer> createState() => _AppointTimerState();
// }
//
// class _AppointTimerState extends State<AppointTimer> {
//   @override
//   void initState() {
//     TimerCubit.get(context).getReservationsForTimer();
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<TimerCubit, TimerState>(
//       builder: (context, state) {
//         if (state is TimerLoading) {
//           AppConstants.loader;
//           return const SizedBox();
//         } else if (state is TimerSuccess) {
//           return Container(
//             padding: const EdgeInsets.all(8),
//             margin: const EdgeInsets.all(10),
//             decoration: BoxDecoration(
//               color: AppConstants.backGroundCardsColor,
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: Row(
//               // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Icon(
//                   Icons.timer_outlined,
//                   size: 30,
//                   color: AppConstants.blueColor,
//                 ),
//                 const SizedBox(width: 20),
//                 // width: widget.w * 0.17,
//                 Text(
//                   'لديكِ حجز بعد :',
//                   style: TextStyle(
//                     color: AppConstants.blueColor,
//                     fontWeight: FontWeight.bold,
//                     fontSize: 13,
//                   ),
//                 ),
//                 const SizedBox(
//                   width: 20,
//                 ),
//                 Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(
//                       ' ث : د : س : ي ',
//                       style: TextStyle(
//                         color: AppConstants.blueColor,
//                         fontWeight: FontWeight.bold,
//                         fontSize: 13,
//                       ),
//                     ),
//                     Text(
//                       TimerNotifier.get(context).timeToDisplay,
//                       // splitTime(),
//                       style: TextStyle(
//                         color: AppConstants.blueColor,
//                         fontWeight: FontWeight.bold,
//                         fontSize: 13,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           );
//         } else if (state is TimerFailure) {
//           AppConstants.openToasterForFailure('حدث خطأ ! حاول مرة اخرى');
//           return Center(
//             child: IconButton(
//                 icon: const Icon(Icons.restart_alt),
//                 onPressed: () {
//                   TimerCubit.get(context).getReservationsForTimer();
//                 }),
//           );
//         } else {
//           // TimerCubit.get(context).getReservationsForTimer();
//           return const SizedBox();
//         }
//       },
//     );
//   }
// }
