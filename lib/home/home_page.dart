import 'package:flutter/material.dart';
import '../app/app_constants.dart';
import '../app/controllers/full_app_controller.dart';
import '../notification/notification_screen.dart';
import 'components/doctor_profile_card.dart';
import '../app/components/custom_title.dart';
import 'components/home_reservation_data_card.dart';
import 'components/latest_updates_list.dart';
import 'components/services_list.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {

    // WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
    //   FullAppController.get(context, listen: false).checkIfThereIsLocalName();
    //
    // });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.only(top: 28, right: 10, left: 10),
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Visibility(
                    visible:  (FullAppController.get(context).currentUser != null),
                    child: InkWell(
                      onTap: () {
                        AppConstants.showQuestionnaireDialog(
                          context: context,
                          message: 'هل تريد تسجيل الخروج من التطبيق؟',
                          onPressedYes: () async {
                            FullAppController.get(context, listen: false).logOut();

                            //TimerNotifier.get(context, listen: false).stopTimer();
                          },
                        );
                      },
                      child: const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Icon(
                          Icons.logout,
                          size: 30,
                        ),
                      ),
                    ),
                  ),
                  // Visibility(
                  //     visible:
                  //         FullAppController.get(context).currentUser != null,
                  //     child: const HomeProfileCard()),
                  Stack(clipBehavior: Clip.none, children: [
                    IconButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const NotificationScreen(),),);
                      },
                      icon: const Icon(
                        Icons.notifications_none_outlined,
                        size: 30,
                      ),
                    ),
                  ])
                ],
              ),
              const DoctorProfileCard(),
              const CustomTitle(
                title: 'خدماتنا',
              ),
              const ServicesList(),
              // if (FullAppController.get(context).currentUser != null)
              //   // const AppointTimer(),

                // Visibility(
                  if(FullAppController.get(context).currentUser != null)
                 const HomeReservationDataCard(),
                // ),

              const LatestUpdatesList(),
            ],
          ),
        ),
      ),
    );
  }
}
