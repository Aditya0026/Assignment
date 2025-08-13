// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:findoc/presentation/home/widget/image_card.dart';
import 'package:flutter/material.dart';

import 'package:findoc/model/image_data.dart';

class ImageBuilder extends StatelessWidget {
  final List<ImageData> imageData;
  const ImageBuilder({super.key, required this.imageData});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: imageData.length,
      itemBuilder: (context, index) {
        final data = imageData[index];
        return ImageCard(imageData: data);
      },
    );
  }
}
