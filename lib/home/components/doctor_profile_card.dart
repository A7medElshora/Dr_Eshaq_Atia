import 'package:flutter/material.dart';

import '../../app/app_constants.dart';

class DoctorProfileCard extends StatelessWidget {
  const DoctorProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.hardEdge,
      margin: const EdgeInsets.symmetric(vertical: 20),
      //padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [AppConstants.blueColor,const Color(0xff3E92CA),],begin: Alignment.topRight, end: Alignment.bottomLeft),
        borderRadius: const BorderRadius.all(
          Radius.circular(20),
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            bottom: -70,
            right: 10,
            child: Container(
              width: 120,
              height: 120,
              decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(100)),
                  color: Color(0xff60ABDE)),
            ),
          ),
          Positioned(
            top: -70,
            left: 10,
            child: Container(
              width: 120,
              height: 120,
              decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(100)),
                  color: Color(0xff60ABDE)),
            ),
          ),
          Row(children: [
          const Expanded(
            flex: 3,
            child: Image(
              image: AssetImage('assets/images/home/logo.png'),
            ),
          ),
          Expanded(
            flex: 5 ,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 2,horizontal: 30),
                    margin: const EdgeInsets.symmetric(vertical: 9),
                    color: Colors.white,
                    child: const Text(
                      'د.اسحاق عطية ',
                      style: TextStyle(
                          fontSize: 13,
                          color: Colors.black,
                          fontFamily: 'cairo',
                          fontWeight: FontWeight.w600),
                    ),
                  ),
                  const Text(
                    ' اخصائي طب الاطفال',
                    style: TextStyle(
                        fontSize: 13,
                        color: Colors.black,
                        fontFamily: 'cairo',
                        fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),
        ]),]
      ),
    );
  }
}
