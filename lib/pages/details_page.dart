import 'package:entertainment_subscribtion_management/pages/dashboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

import '../resources/colors_manager.dart';

class DetailsPage extends StatelessWidget {
  final Map<String, dynamic> plan;

  const DetailsPage({super.key, required this.plan});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.primary,

      appBar: AppBar(
        backgroundColor: ColorsManager.primary,
        foregroundColor: ColorsManager.white,
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (c) => dashboardScreen()),
            );
          },
          icon: Icon(Icons.arrow_back_outlined),
        ),
      ),
      body: Container(
        child: Align(
          alignment: AlignmentGeometry.topCenter,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              SvgPicture.asset(plan["title"] == "Hotstar" ? 'assets/svg/disneydetails.svg': plan["image"], width: plan["detailswidth"]),
              Padding(
                padding: const EdgeInsets.only(top: 45),
                child: Container(
                  width: double.infinity,
                  height: 552,
                  decoration: BoxDecoration(
                    color: ColorsManager.white,
                    borderRadius: BorderRadius.all(Radius.circular(28)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(
                      top: 33,
                      left: 16,
                      right: 16,
                      bottom: 35,
                    ),
                    child: Column(
                      children: [
                        Text(
                          plan["description"],
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Gap(50),
                        Row(
                          children: [
                            Text(
                              "Month",
                              style: TextStyle(
                                color: ColorsManager.primary,
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Spacer(),
                            Text(
                              "March",
                              style: TextStyle(
                                color: ColorsManager.primary,
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                        Gap(35),
                        Row(
                          children: [
                            Text(
                              "Amount",
                              style: TextStyle(
                                color: ColorsManager.primary,
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Spacer(),
                            Text(
                              "Amount-\$12.99",
                              style: TextStyle(
                                color: ColorsManager.primary,
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                        Gap(35),
                        Row(
                          children: [
                            Text(
                              "Begins",
                              style: TextStyle(
                                color: ColorsManager.primary,
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Spacer(),
                            Text(
                              "06 March, 2023",
                              style: TextStyle(
                                color: ColorsManager.primary,
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                        Gap(35),
                        Row(
                          children: [
                            Text(
                              "Ends",
                              style: TextStyle(
                                color: ColorsManager.primary,
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Spacer(),
                            Text(
                              "06 April, 2023",
                              style: TextStyle(
                                color: ColorsManager.primary,
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                        Gap(35),
                        Row(
                          children: [
                            Text(
                              "Type",
                              style: TextStyle(
                                color: ColorsManager.primary,
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Spacer(),
                            Text(
                              plan["subtitle"],
                              style: TextStyle(
                                color: ColorsManager.primary,
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                        Gap(60),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            OutlinedButton( style: OutlinedButton.styleFrom(padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),side: BorderSide(color: ColorsManager.primary , width: 2.5),shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20) )), onPressed: (){}, child: Text("Renew" , style: TextStyle(color: ColorsManager.primary, fontSize: 16,fontWeight: FontWeight.w500),)),
                            Gap(20),
                            ElevatedButton(style:ElevatedButton.styleFrom(padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),backgroundColor: ColorsManager.primary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20) )),onPressed: (){}, child: Text("Cancel" , style: TextStyle(color: ColorsManager.white, fontSize: 16,fontWeight: FontWeight.w500,),)),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
