import 'package:flutter/material.dart';

import '../app_constants.dart';

class MainAppButton extends StatelessWidget {
  final String title;
  final void Function() onPressed;

  const MainAppButton({
    super.key,
    required this.title,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: MediaQuery.sizeOf(context).width * 0.9,
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(10)),
            gradient: LinearGradient(colors: [AppConstants.lightBlueColor,AppConstants.blueColor,])),
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(

            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            padding: const EdgeInsets.only(
              right: 10,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Text(
              title,
              style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 17),
            ),
          ),
        ),
      ),
    );
  }
}
