import 'dart:math' as math;

import 'package:entertainment_subscribtion_management/pages/dashboard.dart';
import 'package:entertainment_subscribtion_management/resources/colors_manager.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class splashScreen extends StatelessWidget {
  const splashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff010923),

      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 30),
        child: Stack(
          children: [
            Image(image: AssetImage('assets/images/splash.png')),

            Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  stops: [0.01, 1],
                  transform: GradientRotation(math.pi / 6.5),
                  begin: Alignment.topCenter,
                  // end: Alignment.bottomCenter,
                  colors: [Color(0xff010923).withOpacity(.2), Color(0xff010923),]
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "On one platform,",
                      style: TextStyle(
                        color: ColorsManager.white,
                        fontSize: 32,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Gap(4),
                    Text(
                      "manage all subscriptions",
                      style: TextStyle(
                        color: ColorsManager.white,
                        fontSize: 23,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Gap(18),
                    Text(
                      "Featuring subscription management, payment reminders, and spending insights",
                      style: TextStyle(
                        color: ColorsManager.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Gap(60),

                    Align(
                        alignment: Alignment.bottomCenter,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: ColorsManager.primary,
                            minimumSize: Size(247, 60),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: (c) => dashboardScreen()));
                          },
                          child: Row(
                            // mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                "I'm ready to begin",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Color(0xff24293E),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Gap(15),
                              Icon(Icons.arrow_forward_sharp),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
