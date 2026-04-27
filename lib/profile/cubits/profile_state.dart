part of 'profile_cubit.dart';

@immutable
abstract class ProfileState {}

class ProfileInitial extends ProfileState {}

class ProfileLoading extends ProfileState {}

class ProfileSuccess extends ProfileState {
  final ProfileModel userProfileData;

  ProfileSuccess({required this.userProfileData});
}

class ProfileFailure extends ProfileState {}
