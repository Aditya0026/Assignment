part of 'image_data_bloc.dart';

sealed class ImageDataState {}

final class ImageDataInitial extends ImageDataState {}

final class ImageDataLoadingState extends ImageDataState {}

final class ImageResDataState extends ImageDataState {
  List<ImageData> data;
  ImageResDataState({required this.data});
}

final class ImageDataErrorState extends ImageDataState {
  final String errorMessage;
  ImageDataErrorState({required this.errorMessage});
}
