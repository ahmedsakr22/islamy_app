import 'package:flutter/material.dart';
import 'package:islamy/home/tabs/hadeth_home.dart';
import 'package:islamy/home/tabs/moshaf_home.dart';
import 'package:islamy/home/tabs/radio_home.dart';
import 'package:islamy/home/tabs/sebha_home.dart';
import 'package:islamy/my_theme.dart';
import 'package:islamy/settings/setting.dart';

class Home_Screen extends StatefulWidget {
  Home_Screen({super.key});

  static const String routName = "home";

  @override
  State<Home_Screen> createState() => _Home_ScreenState();
}

class _Home_ScreenState extends State<Home_Screen> {
  int currentindex = 0;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(
          "assets/images/background.png",
          fit: BoxFit.fitHeight,
          width: double.infinity,
        ),
        Scaffold(
          appBar: AppBar(
            title: Text('islamy'),
            centerTitle: true,
          ),
          bottomNavigationBar: BottomNavigationBar(
            selectedIconTheme: IconThemeData(
              color: mytheme.colorBlack,
            ),
            selectedItemColor: mytheme.colorBlack,
            currentIndex: currentindex,
            onTap: (val) {
              currentindex = val;
              setState(() {});
            },
            items: [
              BottomNavigationBarItem(
                  icon: ImageIcon(AssetImage('assets/images/moshaf_blue.png')),
                  label: "moshaf",
                  backgroundColor: mytheme.colorGold),
              BottomNavigationBarItem(
                icon: ImageIcon(
                  AssetImage('assets/images/ahadeth.png'),
                ),
                label: "ahadeth",
              ),
              BottomNavigationBarItem(
                  icon: ImageIcon(AssetImage('assets/images/sebha_blue.png')),
                  label: "sebha"),
              BottomNavigationBarItem(
                  icon: ImageIcon(AssetImage('assets/images/radio_blue.png')),
                  label: "radio"),
              BottomNavigationBarItem(
                  icon: Icon(Icons.settings), label: "Settings"),
            ],
          ),
          body: tabs[currentindex],
        )
      ],
    );
  }

  List<Widget> tabs = [
    moshaf_home(),
    HadethHome(),
    sebha_home(),
    radio_home(),
    Settings(),
  ];
}
