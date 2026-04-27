import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../app/controllers/full_app_controller.dart';
import '../../../main.dart';
import '../../controller/ask_doctor_controller.dart';
import '../image_cubit/image_cubit.dart';
import '../img_prev_cubit/img_prev_cubit.dart';

part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit() : super(ChatInitial());

  static ChatCubit get(BuildContext context) =>
      BlocProvider.of<ChatCubit>(context);
  dynamic userId;
  dynamic chat;

  void setId(int id) {
    userId = id;
  }

  List<XFile> images = <XFile>[];
  bool visible = false;
  final textController = TextEditingController();
  final AskDoctorController ask = AskDoctorController();

  void initialProcess() async {
    userId = userId ?? FullAppController
        .get(navigatorKey.currentState!.context)
        .currentUser!
        .id;

    emit(ChatLoading());
    loadingInitialChat();
  }

  void loadingInitialChat() async {
    await ask.getChatMessages(userId);
    if (ask.getChatProcess) {
      if (ask.getChat) {
        chat = ask.chatMessages;
        emit(ChatLoaded(chat));
      } else {
        emit(const ChatLoaded([]));
      }
    } else {
      loadingInitialChat();
    }
  }

  void reloadingChat(int uId) async {
    await ask.getChatMessages(uId);
    if (ask.getChatProcess) {
      if (ask.getChat) {
        chat = ask.chatMessages;
        emit(ChatLoaded(chat));
      } else {
        reloadingChat(uId);
      }
    } else {
      reloadingChat(uId);
    }
  }

  void sendMessage(BuildContext context) async {
    if (images.isNotEmpty) {
      sendImage(context);
    } else {
      if (textController.text
          .trim()
          .isNotEmpty ||
          textController.text.trim() != '') {
        await ask.sendMessage(userId, textController.text.trim());
        if (ask.messageSent) {
          reloadingChat(userId);
          unFocus();
          textController.clear();
        }
      }
    }
  }

  unFocus() {
    FocusScope.of(navigatorKey.currentState!.context).unfocus();
  }

  Future<void> loadImages(BuildContext context) async {
    List<XFile>? result = [];
    try {
      ImagePicker i = ImagePicker();
      result = await i.pickMultiImage(imageQuality: 50);
    } catch (e) {
      rethrow;
    }
    if (result.isNotEmpty) {
      returnToInitial();
      images = result;
      imgAdded(images);
      // sendImage(images);
    }
  }

  Future<void> captureImages(BuildContext context) async {
    List<XFile>? result = [];
    try {
      ImagePicker i = ImagePicker();
      var r = await i.pickImage(source: ImageSource.camera, imageQuality: 50);
      if (r != null) {
        result.add(r);
      }
    } catch (e) {
      rethrow;
    }

    if (result.isNotEmpty) {
      returnToInitial();
      images = result;
      imgAdded(images);
      // sendImage(images);
    }
  }

  void sendImage(BuildContext context) async {
    ImgPrevCubit.get(context).imageLoading();
    await ask.sendFile(images, userId, context);
    if (ask.fileUploaded) {
      reloadingChat(userId);
    }
  }

  returnToInitial() {
    ImageCubit.get(navigatorKey.currentState!.context).returnToInitial();
  }

  imgAdded(List<XFile> images) {
    ImgPrevCubit.get(navigatorKey.currentState!.context).imgAdded(images);
  }
}
