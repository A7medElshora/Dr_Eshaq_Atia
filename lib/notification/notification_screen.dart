import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../app/app_constants.dart';
import '../app/components/custom_scaffold.dart';
import 'components/notification_card.dart';
import 'cubits/notification_cubit.dart';
import 'models/notification_model.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  void initState() {
    NotificationCubit.get(context).getNotification();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
        appBarTitle: ' الاشعارات',
        body: BlocBuilder<NotificationCubit, NotificationState>(
          builder: (context, state) {
            if (state is NotificationLoading) {
              return AppConstants.loader;
            } else if (state is NotificationSuccess) {
              List<NotificationModel> notificationList =
                  state.notificationList.reversed.toList();
              if (state.notificationList.isEmpty) {
                return const Center(
                    child: Text(
                  'لا يوجد اشعارات حاليا',
                  style: TextStyle(fontSize: 20),
                ));
              } else {
                return Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    children: [
                      Expanded(
                        child: ListView.separated(
                          itemBuilder: (context, index) {
                            return NotificationCard(
                              title: notificationList[index].title!,
                              subTitle: notificationList[index]
                                  .date!
                                  .toString()
                                  .split('T')[0],
                              content: notificationList[index].text!,
                            );
                          },
                          separatorBuilder: (context, index) {
                            return const SizedBox(height: 10);
                          },
                          itemCount: notificationList.length,
                          shrinkWrap: true,
                        ),
                      ),
                    ],
                  ),
                );
              }
            } else if (state is NotificationFailure) {
              AppConstants.openToasterForFailure('حدث خطأ ');
              return Align(
                alignment: Alignment.topCenter,
                child: IconButton(
                  onPressed: () {
                    NotificationCubit.get(context).getNotification();
                  },
                  icon: const Icon(
                    Icons.restart_alt,
                    size: 40,
                  ),
                ),
              );
            } else {
              NotificationCubit.get(context).getNotification();
              return const SizedBox();
            }
          },
        ));
  }
}
