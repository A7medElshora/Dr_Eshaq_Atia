import 'package:dr_eshaq_atia/profile/models/profile_model.dart';
import 'package:flutter/material.dart';

import '../../app/app_constants.dart';

class ProfileInformationCard extends StatelessWidget {
  final Info userInformation;

  const ProfileInformationCard({super.key, required this.userInformation});

  @override
  Widget build(BuildContext context) {
    TextStyle? style = const TextStyle(fontWeight: FontWeight.w500);
    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.only(top: 20),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),

            offset: const Offset(0, 1), // changes position of shadow
          ),
        ],
        color: AppConstants.backGroundCardsColor,
        borderRadius: const BorderRadius.all(
          Radius.circular(20),
        ),
      ),
      child: Row(
          // mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 1,
              child: Image.asset('assets/images/profile/comment.png'),
            ),
            Expanded(
                flex: 9,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'الاسم : ${userInformation.name ?? 'لا يوجد'}',
                      style: style,
                    ),
                    Text(
                      'رقم الملف :${userInformation.id ?? 'لا يوجد'} ',
                      style: style,
                    ),
                    Text(
                      'تاريخ الميلاد : ${userInformation.birthDate == null ? 'لا يوجد' : userInformation.birthDate.toString().split('T')[0]}',
                      style: style,
                    ),
                    Text(
                      'العمر : ${userInformation.age?? 'لا يوجد'}',
                      style: style,
                    ),
                    Text(
                      'الطول : ${userInformation.height ?? 'لا يوجد'} ',
                      style: style,
                    ),
                    Text(
                      'الوزن : ${userInformation.wieght ?? 'لا يوجد'} ',
                      style: style,
                    ),
                  ],
                ))
          ]),
    );
  }
}
