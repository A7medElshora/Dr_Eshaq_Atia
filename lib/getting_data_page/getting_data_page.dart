import 'package:dr_eshaq_atia/app/app_constants.dart';
import 'package:dr_eshaq_atia/app/controllers/full_app_controller.dart';
import 'package:flutter/material.dart';

class GettingDataPage extends StatefulWidget {
  const GettingDataPage({super.key});

  @override
  State<GettingDataPage> createState() => _GettingDataPageState();
}

class _GettingDataPageState extends State<GettingDataPage> {
  @override
  void initState() {

    super.initState();
    FullAppController.get(context,listen: false).getAllUserData();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppConstants.loader,
          const SizedBox(height: 10),
          const Text('جاري الحصول على بياناتك....'),
        ],
      ),
    );
  }
}
