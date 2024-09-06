import 'package:flutter/material.dart';
import 'package:islamy/my_theme.dart';

import 'show_bottom_sheet.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            "language",
            style: TextStyle(fontSize: 40, color: mytheme.colorGold),
          ),
          SizedBox(
            height: 20,
          ),
          InkWell(
            onTap: () {
              changeLanguage(context);
            },
            child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  "English",
                  style: TextStyle(fontSize: 25),
                )),
          ),
          Text(
            "mode",
            style: TextStyle(fontSize: 40, color: mytheme.colorGold),
          ),
          SizedBox(
            height: 20,
          ),
          Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                "light",
                style: TextStyle(fontSize: 25),
              )),
        ],
      ),
    );
  }

  void changeLanguage(BuildContext context) {
    showModalBottomSheet(
        context: context,
        builder: (context) {
          return show_bottom_sheet();
        });
  }
}
