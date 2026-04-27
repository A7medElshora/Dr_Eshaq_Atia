import 'package:dr_eshaq_atia/getting_data_page/getting_data_page.dart';
import 'package:dr_eshaq_atia/pick_appointment/controllers/pick_date_controller.dart';
import 'package:dr_eshaq_atia/pick_appointment/cubits/login_cubit/login_cubit.dart';
import 'package:dr_eshaq_atia/pick_appointment/cubits/reservation_cubit/reservation_cubit.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

import 'app/app_constants.dart';
import 'app/controllers/full_app_controller.dart';
import 'app/controllers/push_notification_controller.dart';
import 'askDoctor/cubit/chat_cubit/chat_cubit.dart';
import 'askDoctor/cubit/image_cubit/image_cubit.dart';
import 'askDoctor/cubit/img_prev_cubit/img_prev_cubit.dart';
import 'firebase_options.dart';
import 'home/cubits/latest_updates/latest_updates_cubit.dart';
import 'home/cubits/reservation_data/reservation_data_cubit.dart';
import 'notification/cubits/notification_cubit.dart';
import 'dart:io';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

Future<void> init() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await PushNotificationControllerWithFirebase().initNotifications();


}

void main() {
  init();

  HttpOverrides.global =  MyHttpOverrides();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => NotificationCubit()),
        BlocProvider(create: (context) => LoginCubit()),
        BlocProvider(create: (context) => ChatCubit()),
        BlocProvider(create: (context) => ImageCubit()),
        BlocProvider(create: (context) => ImgPrevCubit()),
        ChangeNotifierProvider(create: (_) => FullAppController()),
        ChangeNotifierProvider(create: (context) => PickDateController()),
        BlocProvider(create: (context) => LatestUpdatesCubit()),
        BlocProvider(create: (context) => ReservationCubit()),
        BlocProvider(create: (context) => ReservationDataCubit()),

      ],
      child: MaterialApp(
        navigatorKey: navigatorKey,
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [
          Locale('ar', 'AE'),
        ],
        locale: const Locale('ar', 'AE'),
        title: 'د/اسحاق عطية',
        // themeMode: ThemeMode.system,
        theme: ThemeData(
          fontFamily: 'Cairo',
          colorSchemeSeed: AppConstants.mainColor,
          useMaterial3: true,
          appBarTheme: AppBarTheme(
            color: AppConstants.mainColor,
            titleTextStyle: const TextStyle(
              color: Colors.black,
              fontSize: 18,
            ),
          ),
          buttonTheme: ButtonThemeData(
            buttonColor: AppConstants.mainColor,
          ),
        ),
        home: const GettingDataPage(),
      ),
    );
  }

}
class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}