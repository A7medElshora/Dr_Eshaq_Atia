import 'package:dr_eshaq_atia/pick_appointment/components/reservation_days_list.dart';
import 'package:flutter/material.dart';

import '../../app/components/custom_title.dart';

class ReservationCard extends StatelessWidget {
  const ReservationCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        CustomTitle(title: "اختر اليوم المناسب لك"),
        ReservationDaysList(),
        // TimesWidget(),
      ],
    );
  }
}
