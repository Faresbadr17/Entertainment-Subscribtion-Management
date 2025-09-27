import 'dart:math' as math;

import 'package:entertainment_subscribtion_management/resources/colors_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class CardCarousel extends StatefulWidget {
  const CardCarousel({super.key});

  @override
  State<CardCarousel> createState() => _CardCarouselState();
}

class _CardCarouselState extends State<CardCarousel> {
  final PageController _controller = PageController(
    viewportFraction: .6,
  );

  final List<Map<String, dynamic>> plans = [
    {
      "title": "Netflix",
      "price": "\$9.99",
      "image": "assets/svg/ntflix.svg",
      "imageWidth": 20.0,
      "bgcolor": Color(0xffFAE4E2),
      "circlecolor": Color(0xffB1060F),
      "percent": .6,
      "math": 4.5,
      "time":"7",
    },
    {
      "title": "Prime Video",
      "price": "\$14.99",
      "image": "assets/svg/prime.svg",
      "imageWidth": 42.0,
      "bgcolor": Color(0xffC5EDF6),
      "circlecolor": Color(0xff00A8E1),
      "percent": .2,
      "math": 1.4,
      "time":"2",
    },
    {
      "title": "Spotify",
      "price": "\$24.99",
      "image": "assets/svg/spotify.svg",
      "bgcolor": Color(0xffCAF4D6),
      "imageWidth": 33.0,
      "circlecolor": Color(0xff2EBD59),
      "percent": .7,
      "math": 8.5,
      "time":"15",
    },
    {
      "title": "Netflix",
      "price": "\$9.99",
      "image": "assets/svg/ntflix.svg",
      "bgcolor": Color(0xffFAE4E2),
      "imageWidth": 20.0,
      "circlecolor": Color(0xffB1060F),
      "percent": .6,
      "math": 4.5,
      "time":"7",
    },
    {
      "title": "Prime Video",
      "price": "\$14.99",
      "image": "assets/svg/prime.svg",
      "bgcolor": Color(0xffC5EDF6),
      "imageWidth": 42.0,
      "circlecolor": Color(0xff00A8E1),
      "percent": .2,
      "math": 1.4,
      "time":"2",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 145,
          child: Padding(
            padding: const EdgeInsets.only(left: 2.0),
            child: PageView.builder(
              pageSnapping: false, // 👈 يخلي السحب سايب
              physics: BouncingScrollPhysics(),
              controller: _controller,
              itemCount: plans.length,
              padEnds: false,
              itemBuilder: (context, index) {
                final plan = plans[index];
                return FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6.0),
                    child: Container(
                      child: Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        color: plan["bgcolor"],
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 18),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  SvgPicture.asset(
                                    plan["image"],
                                    width: plan['imageWidth'],
                                  ),
                                  Spacer(),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                        plan["price"],
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),

                                      Text(
                                        "Monthly",
                                        style: TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              Gap(5),
                              Text(
                                plan["title"],
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              Gap(7),
                               Row(
                                 mainAxisSize: MainAxisSize.min,
                                 children: [
                                   CircularPercentIndicator(
                                    reverse: true,
                                    linearGradient: LinearGradient(
                                      colors: [
                                        (plan["circlecolor"] as Color).withOpacity(
                                          1.0,
                                        ),
                                        (plan["circlecolor"] as Color).withOpacity(
                                          0.8,
                                        ),
                                        (plan["circlecolor"] as Color).withOpacity(
                                          0.6,
                                        ),
                                        (plan["circlecolor"] as Color).withOpacity(
                                          0.4,
                                        ),
                                        (plan["circlecolor"] as Color).withOpacity(
                                          0.2,
                                        ),
                                        (plan["circlecolor"] as Color).withOpacity(
                                          0.0,
                                        ),
                                      ],
                                      transform: GradientRotation(
                                        math.pi / (plan["math"]?.toDouble() ?? 1.0),
                                      ),
                                    ),
                                    radius: 13.0,
                                    lineWidth: 4.0,
                                    percent: plan["percent"],
                                    backgroundColor: Colors.transparent,
                                    circularStrokeCap: CircularStrokeCap.round,
                                 center: Text(
                                   (plan["time"]?.toString() ?? '7'),
                                   style: TextStyle(
                                     fontSize: 10,
                                     fontWeight: FontWeight.w500,
                                   ),
                                 ),
                               ),

                        SizedBox(width: 4),
                        Text(
                          "days left",
                          style: TextStyle(
                            fontSize: 10, // حجم خط مناسب للنص الجانبي
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                                 ],
                               ),
                            ],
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
        Gap(12),
        SmoothPageIndicator(
          controller: _controller,
          count: 4,
          effect: const WormEffect(
            activeDotColor: ColorsManager.babyblue,
            dotColor: ColorsManager.white,
            dotHeight: 8,
            dotWidth: 8,
          ),
        ),
      ],
    );
  }
}
