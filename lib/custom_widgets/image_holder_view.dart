import 'package:admin/models/image_model.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class ImageHolderView extends StatelessWidget {
  final ImageModel imageModel;
  final VoidCallback onImagePress;

  const ImageHolderView({
    super.key,
    required this.imageModel,
    required this.onImagePress,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      width: 60,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey, width: 1.5),
      ),
      child: InkWell(
        onTap: onImagePress,
        child: CachedNetworkImage(
          fit: BoxFit.cover,
          imageUrl: imageModel.downloadUrl,
          placeholder:
              (ctx, url) => const Center(child: CircularProgressIndicator()),
          errorWidget: (ctx, url, error) => Icon(Icons.error),
        ),
      ),
    );
  }
}
