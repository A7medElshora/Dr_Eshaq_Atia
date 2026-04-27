import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../app/app_constants.dart';
import '../cubit/img_prev_cubit/img_prev_cubit.dart';

class SelectedImages extends StatelessWidget {
  final List<XFile> images;
  final bool isInLoading;

  const SelectedImages(
      {super.key, required this.images, required this.isInLoading});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: MediaQuery
          .of(context)
          .size
          .height * 0.08,
      child: Column(
        children: [
          if (!isInLoading)
            CircleAvatar(
              backgroundColor: Colors.white,
              child: IconButton(
                onPressed: () {

                  ImgPrevCubit.get(context).deleteAllImages();
                },
                icon: const Icon(Icons.clear),
                color: AppConstants.blueColor,
                highlightColor: Colors.white,
              ),
            ),
          Container(
            height: 90,
            width: MediaQuery
                .of(context)
                .size
                .width,
            color: Colors.white,
            margin: const EdgeInsets.only(top: 2, bottom: 12),
            padding: const EdgeInsets.all(5),
            child:
            // imageLoading
            isInLoading
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
              itemCount: images.length,
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                var x = images[index];
                var asset = File(x.path);

                return Stack(children: [
                  Container(
                    margin: const EdgeInsets.all(3),
                    clipBehavior: Clip.hardEdge,
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(
                        Radius.circular(20),
                      ),
                    ),
                    child: Image.file(
                      asset,
                      width: 75,
                      height: 75,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 25,
                    right: 25,
                    child: CircleAvatar(
                      radius: 15,
                      backgroundColor: Colors.white,
                      child: IconButton(
                        onPressed: () {
                          // images.removeAt(index);
                          // images.removeAt(index);
                          ImgPrevCubit.get(context).deleteImg(index);
                        },
                        icon: const Icon(Icons.clear),
                        iconSize: 15,
                      ),
                    ),
                  )
                ]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
