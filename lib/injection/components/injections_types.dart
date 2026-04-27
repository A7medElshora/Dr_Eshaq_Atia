import 'package:flutter/Material.dart';

import '../../app/app_constants.dart';
import '../controller/injection_controller.dart';

class InjectionsTypes extends StatelessWidget {
  const InjectionsTypes({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 1,
      child: Row(children: [
        Expanded(
          flex: 6,
          child: InkWell(
            onTap: () {
              InjectionsController.get(context, listen: false)
                  .setIndex(0, context);
            },
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 5),
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                gradient: InjectionsController.get(context).currentIndex == 0
                    ? LinearGradient(
                        colors: [
                          AppConstants.mainColor,
                          const Color(0xffF79D6C)
                        ],
                        begin: Alignment.bottomRight,
                        end: Alignment.topLeft,
                      )
                    : null,
                borderRadius: const BorderRadius.all(
                  Radius.circular(20),
                ),
                color: InjectionsController.get(context).currentIndex == 0
                    ? null
                    : AppConstants.backGroundCardsColor,
              ),
              child: Text(
                'تطعيمات اجبارية (وزارة الصحة)',
                style: TextStyle(
                  color: InjectionsController.get(context).currentIndex == 0
                      ? Colors.white
                      : Colors.black,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  fontFamily: AppConstants.mainFontFamily,
                ),
              ),
            ),
          ),
        ),
        Expanded(
          flex: 5,
          child: InkWell(
            onTap: () {
              InjectionsController.get(context, listen: false)
                  .setIndex(1, context);
            },
            child: Container(
              margin: const EdgeInsets.all(5),
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                gradient: InjectionsController.get(context).currentIndex == 1
                    ? LinearGradient(
                        colors: [
                          AppConstants.mainColor,
                          const Color(0xffF79D6C)
                        ],
                        begin: Alignment.bottomRight,
                        end: Alignment.topLeft,
                      )
                    : null,
                borderRadius: const BorderRadius.all(
                  Radius.circular(20),
                ),
                color: InjectionsController.get(context).currentIndex == 1
                    ? null
                    : AppConstants.backGroundCardsColor,
              ),
              child: Text(
                'تطعيمات اضافية ضرورية',
                style: TextStyle(
                  color: InjectionsController.get(context).currentIndex == 1
                      ? Colors.white
                      : Colors.black,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  fontFamily: AppConstants.mainFontFamily,
                ),
              ),
            ),
          ),
        ),
      ]),
    );
  }
}
