import 'package:flutter/material.dart';

import '../app_constants.dart';

class CustomScaffold extends StatelessWidget {
  final String appBarTitle;
  final Widget? body;
  final Widget? bottomNavigationBar;
  final void Function()? whenBack;

  const CustomScaffold({
    super.key,
    required this.appBarTitle,
    required this.body,
    this.whenBack,
    this.bottomNavigationBar
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(

        title: Text(
          appBarTitle,
          style: const TextStyle(
              fontFamily: 'cairo', fontSize: 15, fontWeight: FontWeight.bold,color: Colors.white),
        ),
        leading: IconButton(
          onPressed: () {
            whenBack ?? () {};
            Navigator.pop(context);
          },
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.white,
          ),
        ),

        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(30),
          ),
        ),
        flexibleSpace: Container(
          decoration:  BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
                colors: <Color>[AppConstants.blueColor, AppConstants.lightBlueColor]),
            borderRadius: const BorderRadius.only(bottomRight: Radius.circular(20),bottomLeft: Radius.circular(20))
          ),
        ),
      ),
      body: body,
      bottomNavigationBar:bottomNavigationBar??const SizedBox() ,
    );
  }
}
