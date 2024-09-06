import 'package:flutter/material.dart';
import 'package:islamy/my_theme.dart';

class radio_home extends StatelessWidget {
  const radio_home({super.key});
  static const String routename = "radio";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(children: [
        Container(
          height: 140,
        ),
        Image.asset(
          "assets/images/radio_image.png",
          fit: BoxFit.fitHeight,
          width: double.infinity,
        ),
        Container(
          height: 50,
        ),
        Text(
          "اذاعة القران الكريم",
          style: TextStyle(fontSize: 30),
        ),
        Container(
          height: 50,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.skip_previous,
              size: 50,
              color: mytheme.colorGold,
            ),
            Container(
              width: 20,
            ),
            Icon(
              Icons.play_arrow,
              size: 50,
              color: mytheme.colorGold,
            ),
            Container(
              width: 20,
            ),
            Icon(
              Icons.skip_next,
              size: 50,
              color: mytheme.colorGold,
            ),
          ],
        )
      ]),
    );
  }
}
