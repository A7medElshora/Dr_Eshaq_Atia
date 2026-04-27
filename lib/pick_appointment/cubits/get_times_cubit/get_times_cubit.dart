// import 'package:flutter/Material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
//
// import '../../../app/app_constants.dart';
// import '../../../main.dart';
// import '../../models/times_model/times_model.dart';
// import '../../repositories/pick_appointment_repository.dart';
// import '../reservation_cubit/reservation_cubit.dart';
//
// part 'get_times_state.dart';
//
// class GetTimesCubit extends Cubit<GetTimesState> {
//   GetTimesCubit() : super(GetTimesInitial());
//
//   static GetTimesCubit get(BuildContext context, {bool listen = true}) =>
//       BlocProvider.of<GetTimesCubit>(context, listen: listen);
//  List<String> daysList=[   DateTime.now().toString().split(' ')[0],
//
//   DateTime.now().add(const Duration(days: 1)).toString().split(' ')[0],
//
//   DateTime.now().add(const Duration(days: 2)).toString().split(' ')[0],];
//
//
//   dynamic times;
//  String date = DateTime.now().toString().split(' ')[0];
//
//   void changeDate(int index) async {
//     dynamic date = daysList[index] ;
//     if (date != null) {
//       if (date != this.date) {
//         this.date = date;
//         times = [];
//         getTimes();
//
//       }
//     }
//   }
//
//
//
//   Future<dynamic> confirm(String time, BuildContext context) async {
//     return await showDialog(
//         context: navigatorKey.currentContext!,
//         barrierDismissible: false,
//         builder: (_) {
//           return AlertDialog(
//             title: const Text(
//               'هل تريد حجز هذا الموعد ؟',
//               style: TextStyle(fontFamily: 'cairo'),
//             ),
//             titleTextStyle: const TextStyle(
//               color: Color(0xff000000),
//               fontSize: 20,
//             ),
//             actionsAlignment: MainAxisAlignment.spaceEvenly,
//             actions: [
//               ElevatedButton(
//                 onPressed: () {
//                   ReservationCubit.get(context).reserve(time: time, date: date);
//                 },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: AppConstants.blueColor,
//                   padding: const EdgeInsets.all(6),
//                 ),
//                 child: const Text(
//                   "نعم",
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 20,
//                   ),
//                 ),
//               ),
//               ElevatedButton(
//                 onPressed: () {
//                   Navigator.pop(_);
//                 },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: AppConstants.mainColor,
//                   padding: const EdgeInsets.all(6),
//                 ),
//                 child: const Text(
//                   "لا",
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 20,
//                   ),
//                 ),
//               ),
//             ],
//             shape: const RoundedRectangleBorder(
//                 borderRadius: BorderRadius.all(Radius.circular(32.0))),
//           );
//         });
//   }
//
//   Future<dynamic>  getTimes() async {
//     emit(ReservationLoading());
//     PickAppointmentRepository pickAppointmentRepository =
//         PickAppointmentRepository();
//     await pickAppointmentRepository.getTimesData(date);
//     if (pickAppointmentRepository.getTimesProcessSuccess) {
//       emit(GetTimesSuccess(times: pickAppointmentRepository.times));
//     } else {
//       emit(GetTimesFailure());
//     }
//   }
// }
