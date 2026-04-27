import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../app/app_constants.dart';
import '../app/components/custom_scaffold.dart';
import '../app/components/custom_title.dart';
import 'components/profile_information_card.dart';
import 'components/reservation_data_card.dart';
import 'components/treatment_list.dart';
import 'cubits/profile_cubit.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBarTitle: 'الملف الشخصي',
      body: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          if (state is ProfileLoading) {
            return AppConstants.loader;
          } else if (state is ProfileSuccess) {
            return ListView(padding: const EdgeInsets.all(15), children: [
              const CustomTitle(title: 'المعلومات الشخصية'),
              ProfileInformationCard(
                userInformation: state.userProfileData.info![0],
              ),
              const CustomTitle(title: 'المعلومات الخاصة بالحجز'),
              ReservationDataCard(
                userInformation: state.userProfileData.info![0],
              ),
              const CustomTitle(title: ' التاريخ الطبي والعلاج'),
              TreatmentList(treatment: state.userProfileData.treatment!)
            ]);
          } else if (state is ProfileFailure) {
            AppConstants.openToasterForFailure('خطأ الرجاء المحاولة مرة اخري');
            return Center(
              child: IconButton(
                  onPressed: () {
                    ProfileCubit.get(context).getProfileData();
                  },
                  icon: const Icon(Icons.restart_alt)),
            );
          } else {
            ProfileCubit.get(context).getProfileData();
            return const SizedBox();
          }
        },
      ),
    );
  }
}
