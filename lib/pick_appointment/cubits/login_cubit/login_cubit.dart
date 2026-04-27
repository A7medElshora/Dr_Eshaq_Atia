import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../app/app_constants.dart';
import '../../../app/controllers/full_app_controller.dart';
import '../../../main.dart';
import '../../models/user_model/user_model.dart';
import '../../repositories/pick_appointment_repository.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  static LoginCubit get(BuildContext context) =>
      BlocProvider.of<LoginCubit>(context);

  final TextEditingController userNameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  checkIfFormValid({bool fromPickPage = false, void Function()? whenDone}) {
    if (!formKey.currentState!.validate()) {
      AppConstants.openToasterForFailure(
          'من فضلك أدخل رقم الهاتف و كلمة المرور');
    } else {
      fromPickPage = fromPickPage;
      login(whenDone: whenDone);
    }
  }

  bool fromPickPage = false;

  check() {
    fromPickPage = true;
    emit(LoginLoading());
    FullAppController.get(navigatorKey.currentState!.context, listen: false)
        .check(
      navigatorKey.currentState!.context,
      () {
        emit(LoginSuccess());
      },
      whenNotLogged: () {
        emit(LoginInitial());
      },
      fromPickPage: true,
    );
  }

  login({void Function()? whenDone}) async {
    if (!fromPickPage) {
      // print("lol");
      AppConstants.showLoadingDialog(navigatorKey.currentState!.context);
    }
    emit(LoginLoading());
    PickAppointmentRepository pickAppointmentRepository =
        PickAppointmentRepository();
    await pickAppointmentRepository.login(
      userName: userNameController.text,
      password: passwordController.text,
    );
    if (pickAppointmentRepository.loginSuccess) {
      successLogin(
        pickAppointmentRepository.users,
        whenDone: whenDone,
      );
      clearFields();
    } else {
      emit(LoginFailure());
      failure();
      clearFields();
    }
    fromPickPage = false;
  }

  Future<bool> backGroundLogin({required String userName, required String password})async{
    PickAppointmentRepository pickAppointmentRepository =
    PickAppointmentRepository();
    await pickAppointmentRepository.login(
      userName: userName,
      password: password,
    );
    if (pickAppointmentRepository.loginSuccess) {
      // print(pickAppointmentRepository.users[0].toJson());
      setCurrentUser(pickAppointmentRepository.users[0]);
      return true;
    } else {
     return false;
    }
  }
  setCurrentUser(UserModel user){
    FullAppController.get(navigatorKey.currentState!.context,listen: false).setCurrentUserBackground(user);
  }
  successLogin(List<UserModel> users, {void Function()? whenDone}) {
    if (!fromPickPage) {
      Navigator.pop(navigatorKey.currentState!.context);
      Navigator.pop(navigatorKey.currentState!.context);

    }
    FullAppController.get(
      navigatorKey.currentState!.context,
      listen: false,
    ).setCurrentUser(
      users,
      () {
        whenLogged();
        if (!fromPickPage) whenDone!();
      },
    );
  }

  whenLogged() {
    emit(LoginSuccess());
  }
  checkIfThereIsReservationsAfterLoginSuccess()async{

  }
  failure() {
    if (!fromPickPage) Navigator.pop(navigatorKey.currentState!.context);
    AppConstants.openToasterForFailure('خطأ في اسم المستخدم او كلمة المرور..!');
  }

  clearFields() {
    userNameController.clear();
    passwordController.clear();
  }
}
