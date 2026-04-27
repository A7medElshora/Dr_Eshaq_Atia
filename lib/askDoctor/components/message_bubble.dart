import 'package:flutter/material.dart';

import '../../app/app_constants.dart';
import 'image_viewer.dart';

class MessageBubble extends StatelessWidget {
  final dynamic message;

  const MessageBubble({
    super.key,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Row(
          mainAxisAlignment: message['check_sender'] == 'doctor'
              ? MainAxisAlignment.end
              : MainAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                gradient: message['check_sender'] == 'doctor'? LinearGradient(
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                    colors: <Color>[AppConstants.blueColor, AppConstants.lightBlueColor]):LinearGradient(colors: [AppConstants.mainColor,const Color(0xffF79D6C)],begin: Alignment.bottomRight,end: Alignment.topLeft, ),

                borderRadius: BorderRadius.only(
                  topRight: const Radius.circular(12),
                  topLeft: const Radius.circular(12),
                  bottomLeft: message['check_sender'] == 'doctor'
                      ? const Radius.circular(0)
                      : const Radius.circular(12),
                  bottomRight: message['check_sender'] != 'doctor'
                      ? const Radius.circular(0)
                      : const Radius.circular(12),
                ),
              ),
              width: MediaQuery.of(context).size.width * 0.7,
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              margin: const EdgeInsets.symmetric(vertical: 15, horizontal: 8),
              child: Column(
                crossAxisAlignment: message['check_sender'] == 'doctor'
                    ? CrossAxisAlignment.end
                    : CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Text(
                      message['name'],
                      style: const TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ]),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      message['is_image']
                          ? GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) {
                                    return ImageViewer(
                                      message: message,
                                    );
                                  }),
                                );
                              },
                              child: Hero(
                                tag: message['Id'].toString(),
                                child: Image(
                                  width:
                                      MediaQuery.of(context).size.width * 0.6,
                                  fit: BoxFit.contain,
                                  image: NetworkImage(
                                      '${AppConstants.baseUrl}${message['image_url']}'),
                                ),
                              ),
                            )
                          : Flexible(
                              child: Text(
                                message['message'],
                                style: const TextStyle(
                                  color: Colors.white,
                                ),
                                // textAlign: TextAlign.start,
                              ),
                            ),
                    ],
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        message['senddate'],
                        style: const TextStyle(
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        message['sendtime'],
                        style: const TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
