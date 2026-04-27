import 'package:dr_eshaq_atia/injection/cubits/injections_cubit.dart';
import 'package:dr_eshaq_atia/injection/injection_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../app/controllers/full_app_controller.dart';
import '../../articles/articles_screen.dart';
import '../../articles/cubit/articles_cubit.dart';
import '../../askDoctor/ask_doctor.dart';
import '../../clinic/clinic_screen.dart';
import '../../clinic/cubits/clinic_cubit/clinic_cubit.dart';
import '../../pick_appointment/cubits/reservation_cubit/reservation_cubit.dart';
import '../../pick_appointment/pick_appointment_screen.dart';
import '../../profile/cubits/profile_cubit.dart';
import '../../profile/profile_screen.dart';
import 'home_service_card.dart';

class ServicesList extends StatelessWidget {
  const ServicesList({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(

      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [ HomeServiceCard(
          title: 'نظام العيادة',
          imgName: 'hand',
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => BlocProvider<ClinicCubit>(
                  create: (context) => ClinicCubit(),
                  child: const ClinicScreen(),
                ),
              ),
            );
          },
        ),
            HomeServiceCard(
              title: 'الملف الشخصي',
              imgName: 'profile',
              onTap: () {
                FullAppController.get(context, listen: false).check(
                  context,
                      () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => BlocProvider(
                            create: (context) => ProfileCubit(),
                            child: const ProfileScreen()),
                      ),
                    );
                  },
                );
              },
            ),

         ],),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            HomeServiceCard(
              title: 'حجز موعد كشف',
              imgName: 'calender',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => MultiBlocProvider(providers: [
                      BlocProvider(create: (context) => ReservationCubit()),
                    ], child: const PickAppointmentScreen()),
                  ),
                );
              },
            ),
            HomeServiceCard(
              title: 'اسأل الطبيب',
              imgName: 'chat',
              onTap: () {
                FullAppController.get(context, listen: false).check(
                  context,
                      () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AskDoctor(),
                      ),
                    );
                  },
                );
              },
            )

         ],),
        Column(crossAxisAlignment: CrossAxisAlignment.start,children: [
           HomeServiceCard(
    title: 'المقالات',
    imgName: 'document',
    onTap: () {
    Navigator.push(
    context,
    MaterialPageRoute(
    builder: (_) => BlocProvider(
    create: (context) => ArticlesCubit(),
    child: const ArticlesScreen(),
    ),
    ),
    );
    },
    )
         , HomeServiceCard(
            title: 'التطعيمات',
            imgName: 'vaccination',
            onTap: () {
              FullAppController.get(context, listen: false).check(
                context,
                    () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                      MultiBlocProvider(providers: [
                        //     ChangeNotifierProvider(
                        //   create: (context) => InjectionsController(),
                        BlocProvider(create: (context) => InjectionsCubit()),
                      ],  child: const InjectionPage())
                      //
                      //     ChangeNotifierProvider(
                      //   create: (context) => InjectionsController(),
                      //   child: const InjectionPage(),
                      // ),
                    ),
                  );
                },
              );
            },
          ),],)


      ],
    );
  }
}
