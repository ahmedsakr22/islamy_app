import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islamy/my_theme.dart';
import 'package:islamy/sura_view.dart';

import 'hadeth_view.dart';
import 'home/home_screen.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    initialRoute: Home_Screen.routName,
    routes: {
      hadeth_veiw.routename: (c) => hadeth_veiw(),
      Home_Screen.routName: (c) => Home_Screen(),
      SuraView.routename: (c) => SuraView(),
    },
    theme: mytheme.light_theme,
    darkTheme: mytheme.dark_theme,
    themeMode: ThemeMode.light,
  ));
}
