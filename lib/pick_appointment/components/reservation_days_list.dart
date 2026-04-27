import 'package:flutter/Material.dart';

import '../../app/app_constants.dart';
import '../controllers/pick_appointment_controller.dart';
import '../controllers/pick_date_controller.dart';
import '../cubits/reservation_cubit/reservation_cubit.dart';

class ReservationDaysList extends StatelessWidget {
  const ReservationDaysList({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: MediaQuery.sizeOf(context).width *0.85,
        height:  MediaQuery.sizeOf(context).width ,
        child: ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 30),
          itemCount:ReservationCubit.get(context).daysList.length,
          scrollDirection: Axis.vertical,
          itemBuilder: (context, index) => InkWell(
            onTap:() {
              PickDateController.get(context, listen: false)
                  .setIndex(index, context);
              ReservationCubit.get(context).reservation(date:  PickAppointmentController.dateFormatted(ReservationCubit.get(context).daysList[index]));
              // PickAppointmentController.confirm(
              //     PickAppointmentController.dateFormatted(ReservationCubit.get(context).daysList[index]), context);

            },
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 5,vertical: 10),
              padding:  EdgeInsets.all(MediaQuery.sizeOf(context).width *0.07),
              decoration: BoxDecoration(

                gradient:PickDateController.get(context)
                    .currentIndex == index? LinearGradient(colors: [AppConstants.mainColor,const Color(0xffF79D6C)],begin: Alignment.bottomRight,end: Alignment.topLeft, ):null,

                border: Border.all(
                    width: 1,

                    color:PickDateController.get(context)
                        .currentIndex == index?Colors.transparent:Colors.black),
                borderRadius: const BorderRadius.all(
                  Radius.circular(20),
                ),
                color:PickDateController.get(context, listen: false)
                    .currentIndex == index?AppConstants.blueColor.withOpacity(0.8): AppConstants.backGroundCardsColor,
              ),
              child:  Text(
                ReservationCubit.get(context).daysList[index],style: TextStyle(
                color:PickDateController.get(context, listen: false)
                    .currentIndex == index? Colors.white:Colors.black,
                // fontSize: 25,
                fontWeight: FontWeight.bold,
                fontFamily: AppConstants.mainFontFamily,
              ),
              ),
            ),
          )
        ),
      ),
    );
  }
}
