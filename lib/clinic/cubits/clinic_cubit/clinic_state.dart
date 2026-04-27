part of 'clinic_cubit.dart';

@immutable
abstract class ClinicState {}

class ClinicInitial extends ClinicState {}

class ClinicDataLoading extends ClinicState {}

class ClinicDataSuccess extends ClinicState {
  final List<ClinicModel> clinicData;

  ClinicDataSuccess({required this.clinicData});
}

class ClinicDataFailure extends ClinicState {}
