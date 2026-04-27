import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../app/components/custom_scaffold.dart';
import '../home/components/home_reservation_data_card.dart';
import '../home/controllers/reservations_controller.dart';
import 'components/login_card.dart';
import 'cubits/login_cubit/login_cubit.dart';

class PickAppointmentScreen extends StatefulWidget {
  const PickAppointmentScreen({super.key});

  @override
  State<PickAppointmentScreen> createState() => _PickAppointmentScreenState();
}

class _PickAppointmentScreenState extends State<PickAppointmentScreen> {
  @override
  initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      LoginCubit.get(context).check();
    });
    super.initState();
  }
  @override
  void dispose() {
    ReservationsController reservationsController = ReservationsController();
    reservationsController.clearData();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return CustomScaffold(

      appBarTitle: 'حجز موعد كشف',
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: MediaQuery.sizeOf(context).height * 0.084),
            Image.asset('assets/images/pick_appointment_img.png'),
            SizedBox(height: MediaQuery.sizeOf(context).height * 0.04),
            BlocBuilder<LoginCubit, LoginState>(
              builder: (context, state) {
                if (state is LoginSuccess) {
                 return const HomeReservationDataCard(fromPick: true,);

                //return const ReservationCard();
                } else {
                  return const LoginCard();
                }
              },
            ),

            // const ReservationCard()
          ],
        ),
      ),
    );
  }
}
