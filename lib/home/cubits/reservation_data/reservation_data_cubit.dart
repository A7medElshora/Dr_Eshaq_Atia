
import 'package:dr_eshaq_atia/home/controllers/reservations_controller.dart';
import 'package:flutter/Material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/reservation_data_model.dart';

part 'reservation_data_state.dart';

class ReservationDataCubit extends Cubit<ReservationDataState> {
  ReservationDataCubit() : super(ReservationDataInitial());
  static ReservationDataCubit get(BuildContext context) =>
      BlocProvider.of<ReservationDataCubit>(context);

  getDataOfReservation() async {
    emit(ReservationDataLoading());
    ReservationsController reservationsController = ReservationsController();
    await reservationsController.getReservations();
    if (reservationsController.reservationProcess) {
      emit(GetReservationDataSuccess(reservations: reservationsController.reservations));
    } else {
      emit(GetReservationDataFailure());
    }
  }

}
