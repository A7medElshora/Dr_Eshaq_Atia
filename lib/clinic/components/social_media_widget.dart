import 'package:flutter/material.dart';

import '../cubits/clinic_cubit/clinic_cubit.dart';

class SocialMediaWidget extends StatelessWidget {
  final String facebookUrl, twitterUrl, address, phone;

  const SocialMediaWidget(
      {super.key,
      required this.facebookUrl,
      required this.twitterUrl,
      required this.address,
      required this.phone});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InkWell(
                onTap: () async {
                  ClinicCubit.get(context).lunchPhone(phone);
                },
                child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Icon(
                            Icons.phone_in_talk_rounded,
                            size: 30,
                          ),
                        ),
                        Text(
                          phone,
                          style: const TextStyle(fontSize: 16),
                        ),
                      ],
                    )),
              ),
              InkWell(
                  onTap: () async {},
                  child: Row(
                    children: [
                      const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Icon(
                          Icons.location_on_outlined,
                          size: 30,
                        ),
                      ),
                      Text(
                        address,
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ))
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              InkWell(
                onTap: () async {
                  ClinicCubit.get(context).lunchWhats(phone);
                },
                child: const Image(
                  image: AssetImage("assets/images/social_media/whats_app.png"),
                  width: 45,
                  height: 45,
                ),
              ),
              InkWell(
                onTap: () async {},
                child: const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Image(
                    image:
                        AssetImage("assets/images/social_media/facebook.png"),
                    width: 45,
                    height: 45,
                  ),
                ),
              ),
              InkWell(
                onTap: () async {
                  String fallbackUrl = twitterUrl;
                  ClinicCubit.get(context).lunchTwitter(fallbackUrl);
                },
                child: const Image(
                  image: AssetImage("assets/images/social_media/twitter.png"),
                  width: 45,
                  height: 45,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
