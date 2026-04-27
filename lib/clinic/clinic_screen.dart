
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../app/app_constants.dart';
import '../app/components/app_main_button.dart';
import '../app/components/custom_scaffold.dart';
import '../app/components/custom_title.dart';
import '../pick_appointment/pick_appointment_screen.dart';
import 'components/social_media_widget.dart';
import 'cubits/clinic_cubit/clinic_cubit.dart';

class ClinicScreen extends StatefulWidget {
  const ClinicScreen({super.key});

  @override
  State<ClinicScreen> createState() => _ClinicScreenState();
}

class _ClinicScreenState extends State<ClinicScreen> {
  @override
  void initState() {
    ClinicCubit.get(context).getClinicData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
        appBarTitle: 'نظام العيادة',
        body: Column(
          children: [
            BlocBuilder<ClinicCubit, ClinicState>(
              builder: (context, state) {
                if (state is ClinicDataLoading) {
                  return AppConstants.loader;
                }
               else if (state is ClinicDataSuccess) {
                  if(state.clinicData.isNotEmpty) {
                    return SingleChildScrollView(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: Text(
                                    state.clinicData[0].aboutDoctor.toString(),
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w500),
                                  ),
                                ),
                                Expanded(
                                    flex: 2,
                                    child: Image.asset(
                                        'assets/images/doctor_logo.png')),
                              ],
                            ),
                          ),
                          const CustomTitle(title: 'نظام العيادة'),
                          Text(
                            state.clinicData[0].content ?? '',
                            style: const TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w600),
                          ),
                          SocialMediaWidget(
                            facebookUrl: state.clinicData[0].facebook ?? '',
                            twitterUrl: state.clinicData[0].tweeter ?? '',
                            phone: state.clinicData[0].telephone ?? '',
                            address: state.clinicData[0].address ?? '',
                          ),

                        ]),
                  );
                  }
                  else {
                    return const Center(child: Text('لا يوجد بيانات حاليا...'));
                  }
                } else if (state is ClinicDataFailure) {
                  AppConstants.openToasterForFailure('حدث خطأ ');
                  return Align(
                    alignment: Alignment.center,
                    child: IconButton(
                      onPressed: () {
                        ClinicCubit.get(context).getClinicData();
                      },
                      icon: const Icon(
                        Icons.restart_alt,
                        size: 40,
                      ),
                    ),
                  );
                } else {
                  ClinicCubit.get(context).getClinicData();
                  return const SizedBox();
                }
              },
            ),

          ],
        ),
    bottomNavigationBar:    MainAppButton(
        title: 'حجز ميعاد كشف ',
        onPressed: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) =>
                  const PickAppointmentScreen()));
        }),);
  }
}
