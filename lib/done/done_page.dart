
import 'package:flutter/material.dart';

import '../app/components/app_main_button.dart';
import '../app/components/custom_scaffold.dart';

class DonePage extends StatelessWidget {
  final String date;
  final String number;
  //final void Function()? initTimer;

  const DonePage({
    super.key,
    required this.date,
    required this.number,

  });

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
        appBarTitle: '',
        body: SingleChildScrollView(
          child: Column(children: [
            const SizedBox(
              height: 40,
            ),
            Image.asset('assets/images/done.png'),
            const SizedBox(
              height: 30,
            ),
            const Text(
              'تم حجز الموعد بنجاح!',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                '  يوم ${date.split(' ')[0]}',
                style:
                const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                '  الوقت المتوقع ${date.split(' ')[1]}',
                style:
                const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                '  رقمك :  $number',
                style:
                const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
            ),

            MainAppButton(
                title: 'الذهاب الى الرئيسية',
                onPressed: () {
                 // initTimer!();
                  Navigator.pop(context);
                  Navigator.pop(context);
                })
          ]),
        ));
  }
}
