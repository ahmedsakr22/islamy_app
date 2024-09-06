import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamy/my_theme.dart';

import '../../hadeth_view.dart';

class HadethHome extends StatefulWidget {
  const HadethHome({Key? key}) : super(key: key);

  @override
  State<HadethHome> createState() => _HadethHomeState();
}

class _HadethHomeState extends State<HadethHome> {
  List<HadethDetails> Ahadeth = [];

  @override
  void initState() {
    super.initState();
    loadHadeth();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Image.asset("assets/images/ahadeth_image.png"),
        Divider(
          color: mytheme.colorGold,
          height: 20,
          thickness: 2,
          indent: 20,
          endIndent: 20,
        ),
        Text(
          "الأحاديث النبوية",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
          textAlign: TextAlign.center,
        ),
        Divider(
          color: mytheme.colorGold,
          height: 20,
          thickness: 2,
          indent: 20,
          endIndent: 20,
        ),
        Expanded(
          child: ListView.builder(
            itemCount: Ahadeth.length,
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () {
                  Navigator.of(context).pushNamed(hadeth_veiw.routename,
                      arguments: hadethArgs(
                          title: Ahadeth[index].title,
                          hadethDetails: Ahadeth[index]));
                },
                child: Card(
                  child: Text(
                    Ahadeth[index].title,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  void loadHadeth() async {
    String hadeth = await rootBundle.loadString('assets/files/ahadeth .txt');
    List<String> hadethList = hadeth.split("#");

    for (int i = 0; i < hadethList.length; i++) {
      List<String> hadethText = hadethList[i].trim().split("\n");

      String Title = hadethText[0];
      hadethText.removeAt(0);
      HadethDetails hadethDetails =
          HadethDetails(title: Title, text: hadethText);
      Ahadeth.add(hadethDetails);
    }

    setState(() {});
  }
}

class HadethDetails {
  String title;
  List<String> text;

  HadethDetails({required this.title, required this.text});
}
