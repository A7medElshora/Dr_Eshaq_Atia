import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'image_state.dart';

class ImageCubit extends Cubit<ImageState> {
  ImageCubit() : super(ImageInitial());

  static ImageCubit get(BuildContext context) =>
      BlocProvider.of<ImageCubit>(context);

  bool visible = false;
  void returnToInitial() {
    visible = false;
    emit(ImageInitial());
  }

  void chooseWay() {
    visible = true;
    emit(ChooseTheWay());
  }
}
