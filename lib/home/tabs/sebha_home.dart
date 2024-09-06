import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islamy/my_theme.dart';

class sebha_home extends StatefulWidget {
  const sebha_home({super.key});

  @override
  State<sebha_home> createState() => _sebha_homeState();
}

class _sebha_homeState extends State<sebha_home> {
  int counter = 0;
  List<String> name = ["سبحان الله", "الحمد لله", "الله اكبر"];
  int index = 0;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            Column(
              children: [
                Container(
                  height: 70,
                ),
                Center(child: Image.asset("assets/images/body.png")),
              ],
            ),
            Positioned(
                left: 200,
                child: Center(child: Image.asset("assets/images/head.png")))
          ],
        ),
        Center(
          child: Container(
            height: 65,
            width: 151,
            child: Center(
                child: Text(
              "عدد التسبيحات",
              style: TextStyle(
                fontSize: 25,
              ),
            )),
          ),
        ),
        Center(
            child: Container(
          width: 70,
          height: 80,
          decoration: BoxDecoration(
              color: mytheme.colorGold,
              borderRadius: BorderRadius.circular(20)),
          child: Center(
              child: Text(
            "$counter",
            style: TextStyle(fontSize: 25),
          )),
        )),
        SizedBox(
          height: 20,
        ),
        Center(
            child: InkWell(
          onTap: () {
            setState(() {
              if (counter < 33) {
                counter++;
              } else {
                counter = 0;
                if (index < 2) {
                  index++;
                } else {
                  index = 0;
                }
              }
            });
          },
          child: Container(
            width: 140,
            height: 55,
            decoration: BoxDecoration(
                color: mytheme.colorGold,
                borderRadius: BorderRadius.circular(40)),
            child: Center(
                child: Text(
              "${name[index]} ",
              style: TextStyle(fontSize: 22),
            )),
          ),
        ))
      ],
    );
  }
}
