import 'dart:math' as math;

import 'package:entertainment_subscribtion_management/pages/details_page.dart';
import 'package:entertainment_subscribtion_management/resources/colors_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class SubscribtionCards extends StatefulWidget {
  const SubscribtionCards({super.key});

  @override
  State<SubscribtionCards> createState() => _SubscribtionCardsState();
}

class _SubscribtionCardsState extends State<SubscribtionCards> {
  final PageController _controller = PageController(
    viewportFraction: .45,
  );

  final List<Map<String, dynamic>> sub = [
    {
      "title": "Youtube",
      "price": "\$199",
      "image": "assets/svg/youtube.svg",
      "imageWidth": 60.0,
      "bgcolor": ColorsManager.white,
      "subtitle": "Standard",
      "description":
      "YouTube Premium gives you ad-free videos, offline downloads, and background play for unlimited entertainment.",
      "detailswidth" : 170.0,
    },
    {
      "title": "Hotstar",
      "price": "\$299",
      "image": "assets/svg/disney.svg",
      "imageWidth": 60.0,
      "bgcolor": ColorsManager.white,
      "subtitle": "Platinum",
      "detailswidth" : 150.0,
      "description":
      "Disney+ Hotstar is India's largest premium streaming platform with more than 100000 hours of drama and movies in 17 languages, and coverage of every major sport."
    },
    {
      "title": "ZEE5",
      "price": "\$99",
      "image": "assets/svg/zee5.svg",
      "imageWidth": 50.0,
      "bgcolor": ColorsManager.white,
      "subtitle": "Standard",
      "detailswidth" : 120.0,
      "description":
      "ZEE5 offers 100+ live TV channels, movies, originals, and regional content across 12 languages for your daily entertainment."
    },
    {
      "title": "Youtube",
      "price": "\$199",
      "image": "assets/svg/youtube.svg",
      "imageWidth": 60.0,
      "bgcolor": ColorsManager.white,
      "subtitle": "Standard",
      "detailswidth" : 170.0,
      "description":
      "YouTube Premium gives you ad-free videos, offline downloads, and background play for unlimited entertainment."
    },
    {
      "title": "Hotstar",
      "price": "\$299",
      "image": "assets/svg/disney.svg",
      "imageWidth": 60.0,
      "bgcolor": ColorsManager.white,
      "subtitle": "Platinum",
      "detailswidth" : 150.0,
      "description":
      "Disney+ Hotstar is India's largest premium streaming platform with more than 100000 hours of drama and movies in 17 languages, and coverage of every major sport."
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 200,
          child: Padding(
            padding: const EdgeInsets.only(left: 2.0),
            child: PageView.builder(
              pageSnapping: false, // 👈 يخلي السحب سايب
              physics: BouncingScrollPhysics(),
              controller: _controller,
              itemCount: sub.length,
              padEnds: false,
              itemBuilder: (context, index) {
                final plan = sub[index];
                return FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6.0),
                    child: Container(
                      child: GestureDetector(
                        onTap: (){
                          Navigator.push(context , MaterialPageRoute(builder: (c) => DetailsPage(plan: plan,) ));
                        },
                        child: Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          color: plan["bgcolor"],
                          child: Padding(
                            padding: const EdgeInsets.all(18.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SvgPicture.asset(
                                  plan["image"],
                                  width: plan['imageWidth'],
                                ),
                                Gap(9),
                                Text(
                                  plan["title"],
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  plan["subtitle"],
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Gap(13  ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      plan["price"],
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),

                                    Text(
                                      "Monthly",
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ],
                                ),

                                Gap(5),

                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
