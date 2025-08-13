import 'package:findoc/model/image_data.dart';
import 'package:findoc/repository/image_data_repo/image_data_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'image_data_event.dart';
part 'image_data_state.dart';

class ImageDataBloc extends Bloc<ImageDataEvent, ImageDataState> {
  final ImageDataRepo _dataRepo;
  ImageDataBloc(this._dataRepo) : super(ImageDataInitial()) {
    on<FetchImageEvent>(_fetchImageData);
  }
  Future<void> _fetchImageData(
    FetchImageEvent event,
    Emitter<ImageDataState> emit,
  ) async {
    emit(ImageDataLoadingState());
    try {
      final data = await _dataRepo.fetchData;
      emit(ImageResDataState(data: data));
    } catch (e) {
      emit(ImageDataErrorState(errorMessage: e.toString()));
    }
  }
}
