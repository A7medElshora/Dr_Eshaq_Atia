import 'package:flutter/material.dart';

import '../../app/app_constants.dart';
import '../models/profile_model.dart';

class ReservationDataCard extends StatelessWidget {
  final Info userInformation;

  const ReservationDataCard({super.key, required this.userInformation});

  @override
  Widget build(BuildContext context) {
    TextStyle? style =
        const TextStyle(fontWeight: FontWeight.w600, fontSize: 13,color: Colors.white);

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppConstants.mainColor,
            borderRadius: const BorderRadius.only(
              topRight: Radius.circular(20),
              topLeft: Radius.circular(20),
            ),
            gradient: LinearGradient(colors: [AppConstants.mainColor,const Color(0xffF79D6C)],begin: Alignment.bottomRight,end: Alignment.topLeft, ),

          ),
          child: Row(
              // mainAxisAlignment: MainAxisAlignment.start,
              // crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 1,
                  child: Image.asset('assets/images/profile/profile_icon.png'),
                ),
                Expanded(
                    flex: 5,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'تاريخ الزيارة : ${userInformation.date!= null ? userInformation.date.toString().split('T')[0] : 'لا يوجد'}',
                          style: style,
                        ),
                        Text(
                          'نوع الزيارة : ${userInformation.visitType ?? 'لايوجد'}',
                          style: style,
                        ),
                      ],
                    ))
              ]),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          margin: const EdgeInsets.only(top: 4),
          decoration: BoxDecoration(
            color: AppConstants.mainColor,
            borderRadius: const BorderRadius.only(
              bottomRight: Radius.circular(20),
              bottomLeft: Radius.circular(20),
            ),
            gradient: LinearGradient(colors: [AppConstants.mainColor,const Color(0xffF79D6C)],begin: Alignment.bottomRight,end: Alignment.topLeft, ),

          ),
          child: Row(

              children: [
                const Expanded(
                  flex: 1,
                  child: Icon(Icons.access_time_outlined,color: Colors.white,),

                ),
                Expanded(
                    flex: 5,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Text(
                          'دخول العيادة : ${userInformation.time != null ? int.parse((userInformation.time)!.split(":")[0]) <= 12 ? "${int.parse((userInformation.time)!.split(":")[0])}:${(userInformation.time)!.split(":")[1]} ص" : "${int.parse((userInformation.time)!.split(":")[0]) - 12}:${(userInformation.time)!.split(":")[1]} م" : 'لا يوجد'}',
                          style: style,
                        ),
                        Text(
                          'الدخول للطبيب : ${userInformation.enterTime != null ? int.parse((userInformation.enterTime)!.split(":")[0]) <= 12 ? "${int.parse((userInformation.enterTime)!.split(":")[0])}:${(userInformation.enterTime)!.split(":")[1]} ص" : "${int.parse((userInformation.enterTime)!.split(":")[0]) - 12}:${(userInformation.enterTime)!.split(":")[1]} م" : 'لا يوجد'}',
                          style: style,
                        ),


                      ],
                    ))
              ]),
        ),
      ],
    );
  }
}
