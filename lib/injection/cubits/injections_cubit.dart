import 'package:dr_eshaq_atia/injection/models/VaccinationModel.dart';
import 'package:dr_eshaq_atia/injection/repository/injection_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/Material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../app/controllers/full_app_controller.dart';
import '../../main.dart';

part 'injections_state.dart';

class InjectionsCubit extends Cubit<InjectionsState> {
  InjectionsCubit() : super(InjectionsInitial());

  static InjectionsCubit get(BuildContext context) =>
      BlocProvider.of<InjectionsCubit>(context);




  getAllInjections() async {
    emit(InjectionsLoading());
    InjectionRepository injections = InjectionRepository();
    await injections.getChildInjections(FullAppController.get(navigatorKey.currentState!.context, listen: false)
        .currentUser!
        .id);
    if (injections.getInjectionsSuccess) {
      emit(GetInjectionsSuccess( injections: injections.injections,));
    } else {
      emit(GetInjectionsFailure());
    }
  }
}
