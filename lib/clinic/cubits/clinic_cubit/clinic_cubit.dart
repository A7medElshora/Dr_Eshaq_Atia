import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../controllers/clinic_controller.dart';
import '../../models/clinic_model.dart';

part 'clinic_state.dart';

class ClinicCubit extends Cubit<ClinicState> {
  ClinicCubit() : super(ClinicInitial());

  static ClinicCubit get(BuildContext context) =>
      BlocProvider.of<ClinicCubit>(context);

  getClinicData() async {
    emit(ClinicDataLoading());
    ClinicController clinicController = ClinicController();
    await clinicController.getClinicData();
    if (clinicController.getContentSuccess) {
      emit(ClinicDataSuccess(clinicData: clinicController.clinicContent));
    } else {
      emit(ClinicDataFailure());
    }
  }

  // Future<void> lunchFacebook() async {
  //   String fbProtocolUrl;
  //   if (Platform.isIOS) {
  //     fbProtocolUrl = 'fb://profile/$pageId';
  //   } else {
  //     fbProtocolUrl = 'fb://page/$pageId';
  //   }
  //
  //   try {
  //     // bool launched = await launch(fullUrl, forceSafariVC: false);
  //     bool launched = await launch(fbProtocolUrl, forceSafariVC: false);
  //
  //     if (!launched) {
  //       await launch(fullUrl, forceSafariVC: false);
  //     }
  //   } catch (e) {
  //     await launch(fullUrl, forceSafariVC: false);
  //   }
  // }

  Future<void> lunchTwitter(String fullUrl) async {
    try {
      bool launched = await launchUrl(fullUrl as Uri);

      if (!launched) {
        await launchUrl(
          fullUrl as Uri,
        );
      }
    } catch (e) {
      await launchUrl(
        fullUrl as Uri,
      );
    }
  }

  lunchPhone(String phoneNum) async {
    final url = "tel:+2$phoneNum";
    Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      throw 'Could not launch $url';
    }
  }

  Future<void> lunchWhats(String whatsNum) async {
    String url;
    if (Platform.isAndroid) {
      url = "https://wa.me/+2$whatsNum/?text=${Uri.parse('')}"; // new line
    } else {
      url =
          "https://api.whatsapp.com/send?phone=$whatsNum=${Uri.parse('')}"; // new line
    }
    Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch $url';
    }
  }
}
