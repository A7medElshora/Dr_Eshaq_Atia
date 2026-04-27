import 'package:dr_eshaq_atia/app/components/custom_scaffold.dart';
import 'package:flutter/Material.dart';

import 'components/injections_list.dart';

class InjectionPage extends StatelessWidget {
  const InjectionPage({super.key});

  @override
  Widget build(BuildContext context) {

    return const CustomScaffold(
        appBarTitle: 'التطعيمات',
        body: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
         // InjectionsTypes(),

          InjectionsList(),
        ]));
  }
}


