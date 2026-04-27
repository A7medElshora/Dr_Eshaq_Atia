import 'package:flutter/material.dart';

import '../../app/app_constants.dart';
import '../../app/components/custom_network_image.dart';

class LatestUpdatesCard extends StatelessWidget {
  final String? title, subTitle, imgName;

  const LatestUpdatesCard(
      {super.key,
        required this.title,
        required this.subTitle,
        required this.imgName});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.sizeOf(context).width * 0.57,

      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.only(left: 15),
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        color: AppConstants.backGroundCardsColor,
        borderRadius: const BorderRadius.all(Radius.circular(20)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 5,
            child:CustomNetworkImage(
              imageName: imgName,
            ),
          ),
          Expanded(
            flex: 2,
            child: Center(
              child: Text(
                title ?? '',
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ),
          ),
          // Text(
          //   title ?? '',
          //   textAlign: TextAlign.right,
          //   style: const TextStyle(
          //     fontSize: 11,
          //     color: Color(0xff263238),
          //     fontWeight: FontWeight.w800,
          //   ),
          // ),
          // Text(
          //   subTitle ?? '',
          //   textAlign: TextAlign.right,
          //   style: const TextStyle(
          //     color: Color(0xff263238),
          //     fontSize: 9,
          //     fontWeight: FontWeight.bold,
          //   ),
          //   maxLines: 2,
          //   overflow: TextOverflow.clip,
          // ),
        ],
      ),
    );
  }
}
