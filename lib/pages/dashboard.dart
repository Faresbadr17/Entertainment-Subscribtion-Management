import 'package:entertainment_subscribtion_management/resources/colors_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

import '../widgets/card_carousel.dart';
import '../widgets/subscribtion_cards.dart';

class dashboardScreen extends StatelessWidget {
  const dashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.primary,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(onPressed: (){}, icon: 
        Icon(Icons.menu_rounded) , color: ColorsManager.white, iconSize: 35,) ,
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6),
            child: CircleAvatar(
              radius: 30,
              backgroundImage: AssetImage("assets/images/profile.jpg"),
            ),
          ),
        ],
      ),
      body:
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: Column(
          crossAxisAlignment:CrossAxisAlignment.start,
          children: [
            Text("Hello Alex,", style: TextStyle(color: ColorsManager.white, fontSize: 26, fontWeight: FontWeight.w800),),
            Text("Have a nice day!", style: TextStyle(color: Color(0xffA4A0A0), fontSize: 16, fontWeight: FontWeight.w400),),
            Gap(10),
            SvgPicture.asset('assets/svg/mastercard.svg'),
            Gap(20),
            Text('What\'s coming up', style: TextStyle(color: ColorsManager.white, fontSize: 18, fontWeight: FontWeight.w700),),
            Gap(10),

            CardCarousel(),

            Gap(15),
            Text('The entire subscription list', style: TextStyle(color: ColorsManager.white, fontSize: 18, fontWeight: FontWeight.w700),),
            Gap(10),

            SubscribtionCards(),
          ],
        ),
      )
      ,
    );
  }
}
