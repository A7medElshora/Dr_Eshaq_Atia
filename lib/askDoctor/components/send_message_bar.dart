import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../app/app_constants.dart';
import '../cubit/chat_cubit/chat_cubit.dart';
import '../cubit/image_cubit/image_cubit.dart';

class SendMessageBar extends StatelessWidget {
  final bool visible;

  const SendMessageBar({super.key, required this.visible});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: MediaQuery.of(context).size.height * 0.08,
          width: MediaQuery.of(context).size.width * 0.80,
          padding: const EdgeInsets.all(15),
          margin: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            borderRadius: !visible
                ? const BorderRadius.all(
                    Radius.circular(25),
                  )
                : const BorderRadius.only(
                    topLeft: Radius.circular(25),
                    bottomRight: Radius.circular(25),
                    bottomLeft: Radius.circular(25),
                  ),
            color: AppConstants.backGroundCardsColor,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              BlocBuilder<ImageCubit, ImageState>(
                builder: (context, state) {
                  if (state is ChooseTheWay) {
                    return InkWell(
                      onTap: () {
                        ImageCubit.get(context).returnToInitial();
                      },
                      child: Icon(
                        Icons.arrow_downward_sharp,
                        color: Colors.black,
                        size: MediaQuery.of(context).size.width * 0.1,
                      ),
                    );
                  } else {
                    return InkWell(
                      onTap: () {
                        ImageCubit.get(context).chooseWay();
                      },
                      child: Image(
                        image: const AssetImage("assets/images/attach.png"),
                        color: Colors.black,
                        width: MediaQuery.of(context).size.width * 0.1,
                        height: MediaQuery.of(context).size.width * 0.1,
                      ),
                    );
                  }
                },
              ),
              SizedBox(
                // padding: const EdgeInsets.only(top: 14),
                width: MediaQuery.of(context).size.width * 0.6,
                child: TextField(
                  keyboardType: TextInputType.multiline,
                  maxLines: null,
                  cursorColor: Colors.black,
                  controller: ChatCubit.get(context).textController,

                  style: const TextStyle(
                    color: Colors.black,
                    decoration: TextDecoration.none
                  ),
                  autocorrect: true,
                  enableSuggestions: true,
                  decoration: const InputDecoration(

                    isDense: true,
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.fromLTRB(5.0, 1.0, 5.0, 1.0),
                    hintText: "اكتب رسالتك هنا... ",
                    hintStyle: TextStyle(
                      color: Colors.black,
                    ),

                  ),
                  onChanged: (value) {
                    // setState(() {
                    //   _enteredMessage = value;
                    // });
                  },
                ),
              ),

            ],
          ),
        ),
        InkWell(
          onTap: () {
            ChatCubit.get(context).sendMessage(context);
          },

          child: CircleAvatar(
            backgroundColor: AppConstants.blueColor,

            child: const Image(
              image: AssetImage("assets/images/send_icon.png"),

            ),
          ),
        ),
      ],
    );
  }
}
