import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

part 'img_prev_state.dart';

class ImgPrevCubit extends Cubit<ImgPrevState> {
  ImgPrevCubit() : super(ImgPrevInitial());

  static ImgPrevCubit get(BuildContext context) =>
      BlocProvider.of<ImgPrevCubit>(context);
  List<XFile> images = [];

  void initial() {
    emit(ImgPrevInitial());
  }

  void imageLoading() {
    emit(ImgLoading());
  }

  void imgAdded(List<XFile> img) {
    images = img;
    emit(ImageAdded(images));
  }

  void deleteImg(int index) {
    emit(ImgLoading());

    emit(ImageAdded(images..removeAt(index)));
    if (images.isEmpty) {
      emit(ImgPrevInitial());
    }
  }

  void deleteAllImages() {
    images.clear();
    emit(ImgPrevInitial());
  }
}
