part of 'injections_cubit.dart';

abstract class InjectionsState extends Equatable {
  const InjectionsState();
}

class InjectionsInitial extends InjectionsState {
  @override
  List<Object> get props => [];
}
class InjectionsLoading extends InjectionsState {
  @override
  List<Object> get props => [];
}
class GetInjectionsSuccess extends InjectionsState {
  final List<VaccinationModel>  injections;
   const GetInjectionsSuccess({required this.injections});
  @override
  List<Object> get props => [];
}
class GetInjectionsFailure extends InjectionsState {
  @override
  List<Object> get props => [];
}
