part of 'reservation_data_cubit.dart';

@immutable
abstract class ReservationDataState {}

class ReservationDataInitial extends ReservationDataState {}
class ReservationDataLoading extends ReservationDataState {}
class GetReservationDataSuccess extends ReservationDataState {
  final List< ReservationDataModel> reservations;
   GetReservationDataSuccess({required this.reservations});
}
class GetReservationDataFailure extends ReservationDataState {}
