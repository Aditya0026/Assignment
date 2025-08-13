import 'package:cached_network_image/cached_network_image.dart';
import 'package:findoc/core/services/size_service/size_service.dart';
import 'package:findoc/model/image_data.dart';
import 'package:flutter/material.dart';

class ImageCard extends StatelessWidget {
  final ImageData imageData;

  const ImageCard({super.key, required this.imageData});

  @override
  Widget build(BuildContext context) {
    final height = "0.${imageData.height}";

    return Container(
      margin: EdgeInsets.all(SizeService.width(context) * 0.020),
      padding: EdgeInsets.only(bottom: SizeService.width(context) * 0.020),
      decoration: BoxDecoration(
        color: Colors.grey.shade400,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CachedNetworkImage(
              imageUrl: imageData.url,
              width: double.infinity,
              height: SizeService.height(context) * double.parse(height),
              fit: BoxFit.fill,
              placeholder:
                  (context, url) => Image.asset(
                    "assets/imageplaceholder.png",
                    width: double.infinity,
                    height: SizeService.height(context) * double.parse(height),
                    fit: BoxFit.fill,
                  ),
              errorWidget:
                  (context, url, error) => Image.asset(
                    "assets/imageplaceholder.png",
                    width: double.infinity,
                    height: SizeService.height(context) * double.parse(height),
                    fit: BoxFit.fill,
                  ),
            ),
            const SizedBox(height: 8),
            Text(imageData.title, style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 4),
            Text(
              imageData.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
