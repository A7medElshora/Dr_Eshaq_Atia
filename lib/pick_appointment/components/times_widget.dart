// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
//
// import '../../app/app_constants.dart';
// import '../cubits/get_times_cubit/get_times_cubit.dart';
//
// class TimesWidget extends StatelessWidget {
//   const TimesWidget({
//     super.key,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<GetTimesCubit, GetTimesState>(
//       builder: (context, state) {
//         if (state is ReservationLoading) {
//           return Padding(
//             padding: const EdgeInsets.all(8),
//             child: AppConstants.loader,
//           );
//         } else if (state is GetTimesSuccess) {
//           return Center(
//             child: Column(
//               children: [
//                 state.times.isNotEmpty
//                     ? Wrap(
//                         spacing: 20,
//                         children: [
//                           for (int index = 0;
//                               index < state.times.length;
//                               index++)
//                             InkWell(
//                               onTap: state.times[index].state == 1
//                                   ? null
//                                   : () {
//                                       GetTimesCubit.get(context, listen: false)
//                                           .confirm(
//                                         state.times[index].time_name,
//                                         context,
//                                       );
//                                     },
//                               //                 ? null,
//                               child: Padding(
//                                 padding: const EdgeInsets.all(12.0),
//                                 child: Column(
//                                   children: [
//                                     Text(
//                                       int.parse((state.times[index].time_name)
//                                                   .split(":")[0]) <=
//                                               12
//                                           ? "${int.parse((state.times[index].time_name).split(":")[0]).toString().padLeft(2, '0')}:${(state.times[index].time_name).split(":")[1]}"
//                                           : "${(int.parse((state.times[index].time_name).split(":")[0]) - 12).toString().padLeft(2, '0')}:${(state.times[index].time_name).split(":")[1]}",
//                                       style: TextStyle(
//                                         color: state.times[index].state == 1
//                                             ? const Color(0xffafc4d3)
//                                             : const Color(0xff000000),
//                                         fontSize: 12,
//                                         fontWeight: FontWeight.w500,
//                                       ),
//                                     ),
//                                     Text(
//                                       int.parse((state.times[index].time_name)
//                                                   .split(":")[0]) <
//                                               12
//                                           ? "صباحًا"
//                                           : "مساءًا",
//                                       style: TextStyle(
//                                         fontSize: 12,
//                                         color: state.times[index].state == 1
//                                             ? const Color(0xffafc4d3)
//                                             : const Color(0xff000000),
//                                         fontWeight: FontWeight.w500,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             )
//                         ],
//                       )
//                     : const Center(
//                         child: Text(
//                           'لا يوجد مواعيد اليوم',
//                           style: TextStyle(
//                             fontSize: 14,
//                             color: Colors.black,
//                             shadows: <Shadow>[
//                               Shadow(
//                                 offset: Offset(10.0, 10.0),
//                                 blurRadius: 3.0,
//                                 color: Color.fromARGB(69, 69, 69, 0),
//                               ),
//                               Shadow(
//                                 offset: Offset(10.0, 10.0),
//                                 blurRadius: 8.0,
//                                 color: Color.fromARGB(68, 68, 68, 0),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//               ],
//             ),
//           );
//         } else if (state is GetTimesFailure) {
//           AppConstants.openToasterForFailure('اختر اليوم وحاول مرة اخرى');
//           return Center(
//             child: IconButton(
//                 onPressed: () {
//                   GetTimesCubit.get(context).getTimes();
//                 },
//                 icon: const Icon(Icons.restart_alt)),
//           );
//         } else {
//           GetTimesCubit.get(context).getTimes();
//           return const SizedBox();
//         }
//       },
//     );
//   }
// }
