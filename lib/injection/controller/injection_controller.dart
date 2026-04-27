import 'package:flutter/Material.dart';
import 'package:provider/provider.dart';


class InjectionsController extends ChangeNotifier {
  static InjectionsController get(BuildContext context,
      {bool listen = true}) =>
      Provider.of<InjectionsController>(context, listen: listen);

  int currentIndex=0;

  setIndex(int? index, BuildContext context) {
    if (currentIndex == index) return;
    currentIndex = index!;

    notifyListeners();

   // GetTimesCubit.get(context,listen: false).changeDate(currentIndex);

  }


}

