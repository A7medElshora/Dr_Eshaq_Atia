import 'package:flutter/material.dart';

import '../../app/app_constants.dart';

class NotificationCard extends StatelessWidget {
  final String title, subTitle, content;

  const NotificationCard({
    super.key,
    required this.title,
    required this.subTitle,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.only(bottom: 10, top: 10, right: 25, left: 25),
      clipBehavior: Clip.none,
      decoration: BoxDecoration(
        color: AppConstants.backGroundCardsColor,
        boxShadow: const [
          BoxShadow(
            color: Color(0x1a000000),
            offset: Offset(0, 4),
            blurRadius: 3,
          )
        ],
        borderRadius: const BorderRadius.all(Radius.circular(15)),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  Image.asset('assets/images/notification.png'),
                ],
              ),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  subTitle,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 15),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: SizedBox(
                    width: MediaQuery.sizeOf(context).width * 0.6,
                    child: Text(
                      content,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
