import 'package:equatable/equatable.dart';
import 'package:flutter/Material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../app/app_constants.dart';
import '../../../done/done_page.dart';
import '../../../main.dart';
import '../../repositories/pick_appointment_repository.dart';

part 'reservation_state.dart';

class ReservationCubit extends Cubit<ReservationState> {
  ReservationCubit() : super(ReservationInitial());

  static ReservationCubit get(
    BuildContext context,
  ) =>
      BlocProvider.of<ReservationCubit>(
        context,
      );
  List<String> daysList=
  [
    DateTime.now().toString().split(' ')[0],

    DateTime.now().add(const Duration(days: 1)).toString().split(' ')[0],

    DateTime.now().add(const Duration(days: 2)).toString().split(' ')[0],
  ];

  confirmReservation({ required date}) async {
    Navigator.pop(navigatorKey.currentState!.context);
    AppConstants.showLoadingDialog(navigatorKey.currentState!.context);
    SharedPreferences s = await SharedPreferences.getInstance();

    var userId = s.getInt('id');

    PickAppointmentRepository pickAppointmentRepository =
        PickAppointmentRepository();
    await pickAppointmentRepository.confirmReservation(
        date, userId!);
    if (pickAppointmentRepository.confirmReservationSuccess) {
      reactToResult(
        pickAppointmentRepository.res,
        pickAppointmentRepository.message,
        pickAppointmentRepository.expDateTime,
        pickAppointmentRepository.turn,

      );
    } else {
      AppConstants.openToasterForFailure('حدث خطأ ! حاول مرة اخرى');
    }
  }
  reservation({ required date}) async {
    AppConstants.showLoadingDialog(navigatorKey.currentState!.context);




    PickAppointmentRepository pickAppointmentRepository =
    PickAppointmentRepository();

    await pickAppointmentRepository.reservation(
        date,);
    if (pickAppointmentRepository.reservationSuccess ) {
      AppConstants.confirmTheReservation(pickAppointmentRepository.reservationDetailsList);
    } else {
      AppConstants.openToasterForFailure('حدث خطأ ! حاول مرة اخرى');
    }
  }

  reactToResult(
      bool res,
      String message,
      String date,
      String turn,
      ) {
    Navigator.pop(navigatorKey.currentState!.context);
    res
        ? Navigator.push(
        navigatorKey.currentState!.context,
        MaterialPageRoute(
            builder: (_) => DonePage(
              date: date,
              number: turn,
              // initTimer: () {
              //   TimerCubit.get(navigatorKey.currentState!.context)
              //       .getReservationsForTimer();
              // },
            )))
        : AppConstants.openToasterForFailure(message);
  }
}
