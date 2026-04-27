import 'package:flutter/material.dart';

import '../app_constants.dart';

class CustomNetworkImage extends StatelessWidget {
  final String? imageName;
  final double? imageWidth;

  const CustomNetworkImage({
    super.key,
    required this.imageName,
    this.imageWidth,
  });

  @override
  Widget build(BuildContext context) {
    if (imageName == null || imageName == 'null') {
      return Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(
              Icons.emoji_emotions_outlined,
              color: AppConstants.mainColor,
            ),
          ],
        ),
      );
    } else {
      return Image.network(
        '${AppConstants.baseUrl}$imageName',
        width: imageWidth,
        fit: BoxFit.fitWidth,
        frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
          return child;
        },
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) {
            return child;
          } else {
            return const Padding(
              padding: EdgeInsets.all(8.0),
              child: Center(
                child: CircularProgressIndicator(),
              ),
            );
          }
        },
        errorBuilder:
            (BuildContext context, Object exception, StackTrace? stackTrace) {
          return Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(
                  Icons.emoji_emotions_outlined,
                  color: AppConstants.mainColor,
                ),
              ],
            ),
          );
        },
      );
    }
  }
}
