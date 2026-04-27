part of 'img_prev_cubit.dart';

abstract class ImgPrevState extends Equatable {
  const ImgPrevState();
}

class ImgPrevInitial extends ImgPrevState {
  @override
  List<Object> get props => [];
}

class ImageAdded extends ImgPrevState {
  final List<XFile> images;
  const ImageAdded(this.images);
  @override
  List<Object> get props => [images];
}

class ImgLoading extends ImgPrevState {
  @override
  List<Object> get props => [];
}
