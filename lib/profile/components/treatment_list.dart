import 'package:dr_eshaq_atia/profile/components/treatment_card.dart';
import 'package:dr_eshaq_atia/profile/models/profile_model.dart';
import 'package:flutter/Material.dart';

class TreatmentList extends StatelessWidget {
  final List<Treatment> treatment;

  const TreatmentList({super.key, required this.treatment});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: treatment.isEmpty
          ? const Center(
              child: Text(
                'لا يوجد',
                style: TextStyle(
                  fontSize: 25,
                  color: Color(0xff9b9c9e),
                ),
              ),
            )
          : Wrap(children: [
              for (int index = 0; index < treatment.length; index++)
                TreatmentCard(
                    treatment: treatment[index].treatment.toString(),
                    dosage: treatment[index].dosage.toString())
            ]),
    );
  }
}
