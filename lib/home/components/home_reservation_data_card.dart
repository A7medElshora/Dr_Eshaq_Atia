import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../app/app_constants.dart';
import '../../pick_appointment/components/reservation_card.dart';
import '../cubits/reservation_data/reservation_data_cubit.dart';

class HomeReservationDataCard extends StatefulWidget {
  final bool fromPick;
  const HomeReservationDataCard({super.key,this.fromPick = false});

  @override
  State<HomeReservationDataCard> createState() => _HomeReservationDataCardState();
}

class _HomeReservationDataCardState extends State<HomeReservationDataCard> {
  @override
  void initState() {
  //  ReservationDataCubit.get(context).getDataOfReservation();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReservationDataCubit, ReservationDataState>(
      builder: (context, state) {
        if (state is ReservationDataLoading) {
          AppConstants.loader;
          return const SizedBox();
        } else if (state is GetReservationDataSuccess) {
          if(state.reservations.isEmpty){
            if(widget.fromPick){
              return const ReservationCard();
            }
            return const SizedBox(height: 10,);
          }else{
            return  SizedBox(height: MediaQuery.sizeOf(context).height*0.15,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount:state.reservations.length ,
                itemBuilder: (context, index) => Center(
                child: Container(
                  padding: const EdgeInsets.all(10),
                  margin: const EdgeInsets.all(8),
                  width: MediaQuery.sizeOf(context).width,
                  decoration:  BoxDecoration(color: AppConstants.backGroundCardsColor,
                    borderRadius: const BorderRadius.all( Radius.circular(8),

                    ),),child:   Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      if(state.reservations[index].name!=null)
                        Text('اسم المريض : ${state.reservations[index].name}',style:  TextStyle( fontSize: 12,fontFamily: AppConstants.mainFontFamily,fontWeight: FontWeight.bold),),

                      if(state.reservations[index].date!=null)
                        Text('تاريخ الحجز : ${state.reservations[index].date}',style:  TextStyle( fontSize: 12,fontFamily: AppConstants.mainFontFamily,fontWeight: FontWeight.bold),),
                      if(state.reservations[index].timeName!=null)
                        Text('الوقت المتوقع للدخول : ${state.reservations[index].timeName?.split(':')[0]}:${state.reservations[0].timeName?.split(':')[1]}',style:  TextStyle( fontSize: 12,fontFamily: AppConstants.mainFontFamily,fontWeight: FontWeight.bold),),
                      if(state.reservations[index].sorting!=null)
                        Text('ترتيب الكشف : ${state.reservations[index].sorting}',style:  TextStyle( fontSize: 12,fontFamily: AppConstants.mainFontFamily,fontWeight: FontWeight.bold),),
                      if(state.reservations[index].sorting!=null)
                        Text('رقم الكشف الحالي : ${state.reservations[index].currentSort}',style:  TextStyle( fontSize: 12,fontFamily: AppConstants.mainFontFamily,fontWeight: FontWeight.bold),),


                    ]),
                ),
              ),),
            );
          }

        } else if (state is GetReservationDataFailure) {
          AppConstants.openToasterForFailure(
              'حدث خطأ . الرجاء المحاولة مرة اخرى');
          return
           const SizedBox();
          // );
        } else {
          ReservationDataCubit.get(context).getDataOfReservation();
          return const SizedBox();
        }
      },
    );
  }
}
