import 'package:dr_eshaq_atia/profile/models/profile_model.dart';
import 'package:flutter/Material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../app/controllers/full_app_controller.dart';
import '../../main.dart';
import '../controllers/profile_controller.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(ProfileInitial());

  static ProfileCubit get(BuildContext context) =>
      BlocProvider.of<ProfileCubit>(context);



  getProfileData() async {
    emit(ProfileLoading());
    ProfileController profileController = ProfileController();
    await profileController.selectedUserData(
        FullAppController.get(navigatorKey.currentState!.context, listen: false)
            .currentUser!
            .id);
    if (profileController.getProfileDataSuccess) {
      emit(ProfileSuccess(userProfileData: profileController.userData));
    } else {
      emit(ProfileFailure());
    }
  }
}
