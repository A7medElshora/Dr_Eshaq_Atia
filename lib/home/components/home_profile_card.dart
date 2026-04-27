// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import '../../app/app_constants.dart';
// import '../../app/controllers/full_app_controller.dart';
// import '../../app/controllers/shared_controller.dart';
//
// class HomeProfileCard extends StatefulWidget {
//   const HomeProfileCard({Key? key}) : super(key: key);
//
//   @override
//   State<HomeProfileCard> createState() => _HomeProfileCardState();
// }
//
// class _HomeProfileCardState extends State<HomeProfileCard> {
//   @override
//   void initState() {
//     getUserName();
//     super.initState();
//   }
//
//   String name = '';
//
//   getUserName() async {
//     SharedPreferences s = await SharedPreferences.getInstance();
//     name = s.getString('name')!;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         const Image(
//           image: AssetImage('assets/images/home/profile_icon.png'),
//         ),
//         Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Text(
//             ' مرحبا , ${FullAppController
//                 .get(context)
//                 .currentUser!
//                 .name}',
//             style: const TextStyle(
//                 fontSize: 20,
//                 color: Colors.black,
//                 fontFamily: 'cairo',
//                 fontWeight: FontWeight.w600),
//           ),
//         ),
//         InkWell(
//           onTap: () {
//             AppConstants.showQuestionnaireDialog(
//               context: context,
//               message: 'هل تريد تسجيل الخروج من التطبيق؟',
//               onPressedYes: () async {
//                 FullAppController.get(context, listen: false).clearUsers();
//
//                 await SharedController.removeUserNameAndPassword(context);
//                 AppConstants.openToasterForSuccess('تم تسجيل الخروج بنجاح');
//                 //TimerNotifier.get(context, listen: false).stopTimer();
//               },
//             );
//           },
//           child: const Icon(
//             Icons.keyboard_arrow_down_outlined,
//             size: 30,
//           ),
//         )
//       ],
//     );
//   }
// }
