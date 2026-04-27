import 'package:dr_eshaq_atia/pick_appointment/components/reservation_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../app/app_constants.dart';
import '../../app/components/app_main_button.dart';
import '../../app/components/custom_text_input_field.dart';
import '../../app/components/custom_title.dart';
import '../cubits/login_cubit/login_cubit.dart';

class LoginCard extends StatelessWidget {
  const LoginCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginCubit, LoginState>(
      builder: (context, state) {
        if (state is LoginLoading) {
          return Padding(
            padding: EdgeInsets.all(MediaQuery.sizeOf(context).width * 0.3),
            child: AppConstants.loader,
          );
        } else if (state is LoginSuccess) {
          return const ReservationCard();
        } else {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
                color: Colors.white),
            child: Form(
              key: LoginCubit.get(context).formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const CustomTitle(title: 'تسجيل الدخول'),
                  CustomTextInputField(
                    controller: LoginCubit.get(context).userNameController,
                    hintText: 'اسم المستخدم',
                    emptyWarningText: 'من فضلك اخل اسم المستخدم',
                  ),
                  CustomTextInputField(
                    controller: LoginCubit.get(context).passwordController,
                    hintText: 'كلمة المرور',
                    emptyWarningText: '  من فضلك اخل كلمة المرور ',
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: MainAppButton(
                      title: 'دخول',
                      onPressed: () {
                        LoginCubit.get(context)
                            .checkIfFormValid(fromPickPage: true,whenDone: (){});
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        }
      },
    );
  }
}
