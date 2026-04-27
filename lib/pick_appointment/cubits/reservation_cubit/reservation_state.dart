part of 'reservation_cubit.dart';

abstract class ReservationState extends Equatable {
  const ReservationState();
}

class ReservationInitial extends ReservationState {
  @override
  List<Object> get props => [];
}

class ReserveSuccess extends ReservationState {


  @override
  List<Object> get props => [];
}

class ReserveFailure extends ReservationState {
  @override
  List<Object> get props => [];
}

class ReserveLoading extends ReservationState {
  @override
  List<Object> get props => [];
}
