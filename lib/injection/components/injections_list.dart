import 'package:dr_eshaq_atia/injection/cubits/injections_cubit.dart';
import 'package:flutter/Material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../app/app_constants.dart';
import '../../app/components/custom_title.dart';

class InjectionsList extends StatelessWidget {
  const InjectionsList({
    super.key,

  });



  @override
  Widget build(BuildContext context) {
   
    TextStyle? style =
    const TextStyle(fontWeight: FontWeight.w600, fontSize: 13,color: Colors.black);

    return BlocBuilder<InjectionsCubit, InjectionsState>(
  builder: (context, state) {
    if (state is InjectionsLoading) {
      return AppConstants.loader;
    }
    else if(state is GetInjectionsSuccess){
      if(state.injections.isNotEmpty) {
        return Expanded(
       flex: 8,
       child: Column(
         children: [
           const Padding(
             padding: EdgeInsets.only(right: 10.0),
             child: CustomTitle(title: 'التطعيمات الخاصة بطفلك'),
           ),
           ListView.builder(
             itemCount: state.injections.length,
             itemBuilder: (context, index) => Container(
               padding: const EdgeInsets.all(20),
               margin: const EdgeInsets.only(bottom: 10, top: 10, right: 25, left: 25),
               clipBehavior: Clip.none,
               decoration: BoxDecoration(
                 color: AppConstants.backGroundCardsColor,
                 boxShadow: const [
                   BoxShadow(
                     color: Color(0x1a000000),
                     offset: Offset(0, 4),
                     blurRadius: 3,
                   )
                 ],
                 borderRadius: const BorderRadius.all(Radius.circular(15)),
               ),
               child:  Row(
                   crossAxisAlignment: CrossAxisAlignment.start,
                   children: [

                     Expanded(
                         flex: 10,
                         child: Column(
                           crossAxisAlignment: CrossAxisAlignment.start,
                           children: [
                             Row(
                               children: [
                                 Text(
                                   'اسم التطعيم : ',
                                   style: style,
                                 ),
                                 Text(
                                   '${state.injections[index].name}',
                                   style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13,color: AppConstants.mainColor),
                                 ),
                               ],
                             ),
                             Text(
                               'تاريخ التطعيم : ${state.injections[index].date.toString().split('T')[0]}',
                               style: style,
                             ),
                             Text(
                               'سن التطعيم : ${state.injections[index].age}',
                               style: style,
                             ),
                           ],
                         )),
                     Expanded(
                       flex: 1,
                       child:Image.asset('assets/images/home/vaccination.png',color: AppConstants.mainColor),

                     ),
                   ]),
             ),
           ),
         ],
       ),);
      }
      else {
        return const Center(child: Text('لا يوجد تطعيمات حاليا...'));
      }
   }
    else if (state is GetInjectionsFailure) {
      AppConstants.openToasterForFailure('خطأ الرجاء المحاولة مرة اخري');
      return Center(
        child: IconButton(
            onPressed: () {
              InjectionsCubit.get(context).getAllInjections();
            },
            icon: const Icon(Icons.restart_alt)),
      );
    } else {
      InjectionsCubit.get(context).getAllInjections();
      return const SizedBox();
    }
  },
);
  }
}