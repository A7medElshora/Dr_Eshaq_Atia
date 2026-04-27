import 'package:flutter/material.dart';

import '../../app/app_constants.dart';

class HomeServiceCard extends StatelessWidget {
  final String title, imgName;
  final void Function()? onTap;

  const HomeServiceCard(
      {super.key,
      required this.title,
      required this.imgName,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: MediaQuery.sizeOf(context).width*0.26,
        height: MediaQuery.sizeOf(context).width*0.26,
        padding: const EdgeInsets.symmetric(horizontal:8, vertical: 25),
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [AppConstants.mainColor,const Color(0xffF79D6C)],begin: Alignment.bottomRight,end: Alignment.topLeft, ),

            borderRadius: const BorderRadius.all(Radius.circular(15))),
        child: Column(children: [
          Image.asset('assets/images/home/$imgName.png'),
          Padding(
            padding: const EdgeInsets.only(top: 10.0),
            child: Center(
              child: Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 10,color: Colors.white),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}
