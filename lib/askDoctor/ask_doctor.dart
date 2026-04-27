import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../app/app_constants.dart';
import '../app/components/custom_scaffold.dart';
import '../app/controllers/push_notification_controller.dart';
import 'components/message_bubble.dart';
import 'components/selected_images.dart';
import 'components/send_message_bar.dart';
import 'cubit/chat_cubit/chat_cubit.dart';
import 'cubit/image_cubit/image_cubit.dart';
import 'cubit/img_prev_cubit/img_prev_cubit.dart';

class AskDoctor extends StatefulWidget {
  const AskDoctor({
    super.key,
  });

  @override
  State<AskDoctor> createState() => _AskDoctorState();
}

class _AskDoctorState extends State<AskDoctor> {
  @override
  void initState() {
    PushNotificationControllerWithFirebase.enterChat();
    ChatCubit.get(context).initialProcess();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvoked:  (pop) {
        PushNotificationControllerWithFirebase.leaveChat();
      },
      child: CustomScaffold(
        appBarTitle: 'اسأل الطبيب',
        whenBack: () {
          PushNotificationControllerWithFirebase.leaveChat();
        },
        body: SafeArea(
          child: Center(
            child: Container(
              constraints: BoxConstraints.tight(MediaQuery.of(context).size),
              child: Stack(children: [
                Column(
                  children: [
                    Expanded(
                      child: BlocBuilder<ChatCubit, ChatState>(
                        builder: (BuildContext context, state) {
                          if (state is ChatLoading) {
                            return const Center(
                                child: CircularProgressIndicator());
                          } else if (state is ChatLoaded) {
                            dynamic chat = state.chat.reversed.toList();
                            return ListView.builder(
                              shrinkWrap: true,
                              reverse: true,
                              itemCount: chat.length,
                              itemBuilder: (context, index) {
                                return MessageBubble(
                                  message: chat[index],
                                  key: ValueKey(chat[index]['Id'].toString()),
                                );
                              },
                            );
                          } else {
                            return const Center(
                                child: CircularProgressIndicator());
                          }
                        },
                      ),
                    ),
                    BlocBuilder<ImageCubit, ImageState>(
                      builder: (context, state) {
                        if (state is ChooseTheWay) {
                          return const SendMessageBar(
                            visible: true,
                          );
                        } else {
                          return const SendMessageBar(
                            visible: false,
                          );
                        }
                      },
                    )
                  ],
                ),
                BlocBuilder<ImgPrevCubit, ImgPrevState>(
                    builder: (context, state) {
                  if (state is ImageAdded) {
                    return SelectedImages(
                        images: state.images, isInLoading: false);
                  } else if (state is ImgLoading) {
                    return const SelectedImages(images: [], isInLoading: true);
                  } else {
                    return const SizedBox();
                  }
                }),
                BlocBuilder<ImageCubit, ImageState>(
                  builder: (context, state) {
                    if (state is ChooseTheWay) {
                      return Positioned(
                        bottom: MediaQuery.of(context).size.height * 0.08,
                        right: MediaQuery.of(context).size.width * 0.011,
                        child: Container(
                          width: MediaQuery.of(context).size.width * 0.18,
                          padding: const EdgeInsets.all(5),
                          margin: const EdgeInsets.only(right: 11),
                          decoration: BoxDecoration(
                            color: AppConstants.backGroundCardsColor,
                            borderRadius: const BorderRadius.only(
                              topRight: Radius.circular(25),
                              topLeft: Radius.circular(25),
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              IconButton(
                                tooltip: ' المعرض',
                                onPressed: () async {
                                  await ChatCubit.get(context)
                                      .loadImages(context);
                                },
                                icon: const Icon(Icons.photo),
                                color: Colors.black,
                                iconSize: 40,
                              ),
                              IconButton(
                                tooltip: 'كاميرا',
                                onPressed: () async {
                                  await ChatCubit.get(context)
                                      .captureImages(context);
                                },
                                icon: const Icon(Icons.camera_alt),
                                color: Colors.black,
                                iconSize: 40,
                              ),
                            ],
                          ),
                        ),
                      );
                    } else {
                      return const SizedBox();
                    }
                  },
                ),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
