import 'package:flutter/material.dart';

import '../../app/app_constants.dart';

class TreatmentCard extends StatelessWidget {
  final String treatment, dosage;

  const TreatmentCard({super.key, required this.treatment, required this.dosage});

  @override
  Widget build(BuildContext context) {
    const TextStyle cardTextStyle = TextStyle(
      color: Colors.black,
      fontSize: 14,
      fontWeight: FontWeight.w300,
    );
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      margin: const EdgeInsets.all(8),
      color: AppConstants.backGroundCardsColor,
      child: SizedBox(
        width: MediaQuery.sizeOf(context).width,
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  treatment,
                  textDirection: TextDirection.ltr,
                  textAlign: TextAlign.center,
                  style: cardTextStyle,
                ),
                Text(
                  dosage,
                  textAlign: TextAlign.center,
                  style: cardTextStyle,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
