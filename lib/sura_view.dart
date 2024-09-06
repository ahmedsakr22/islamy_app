import 'package:flutter/material.dart';

import 'package:flutter/services.dart' show rootBundle;

class SuraView extends StatefulWidget {
  static const String routename = "sura";

  @override
  State<SuraView> createState() => _SuraViewState();
}

class _SuraViewState extends State<SuraView> {
  List<String> verses = [];

  @override
  Widget build(BuildContext context) {
    var args = ModalRoute.of(context)!.settings.arguments as suraDetailsArgs;
    if (verses.isEmpty) {
      insertSura(args.index);
    }
    return Stack(
      children: [
        Image.asset(
          "assets/images/background.png",
          fit: BoxFit.fitHeight,
          width: double.infinity,
        ),
        Scaffold(
            appBar: AppBar(
              title: Text(args.name),
              centerTitle: true,
            ),
            body: verses.isEmpty
                ? Center(child: CircularProgressIndicator())
                : ListView.builder(
                    itemCount: verses.length,
                    itemBuilder: (c, index) {
                      return Center(
                        child: Text(
                          verses[index],
                          style: TextStyle(fontSize: 20),
                        ),
                      );
                    })),
      ],
    );
  }

  void insertSura(index) async {
    // insert sura code here
    String data = await rootBundle.loadString('assets/files/${index + 1}.txt');
    List<String> lines = data.split("\n");
    verses = lines;
    setState(() {});
  }
}

class suraDetailsArgs {
  String name;
  int index;
  suraDetailsArgs({required this.name, required this.index});
}
