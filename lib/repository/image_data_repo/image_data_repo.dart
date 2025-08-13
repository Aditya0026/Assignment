import 'package:findoc/model/image_data.dart';
import 'package:findoc/network/network_provide.dart';

class ImageDataRepo {
  final NetworkProvide _networkProvide;

  ImageDataRepo({required NetworkProvide networkProvide})
    : _networkProvide = networkProvide;

  Future<List<ImageData>> get fetchData async {
    try {
      final rawdata = await _networkProvide.fetchData;
      final data = rawdata.map((e) => ImageData.fromJson(e)).toList();
      return data;
    } catch (_) {
      rethrow;
    }
  }
}
