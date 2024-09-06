import 'package:flutter/material.dart';
import 'package:islamy/home/tabs/hadeth_home.dart';

class hadeth_veiw extends StatelessWidget {
  const hadeth_veiw({super.key});

  static const String routename = "hadeth";

  @override
  Widget build(BuildContext context) {
    var args = ModalRoute.of(context)!.settings.arguments as hadethArgs;
    return Stack(
      children: [
        Image.asset(
          "assets/images/background.png",
          fit: BoxFit.fitHeight,
          width: double.infinity,
        ),
        Scaffold(
          appBar: AppBar(
            title: Text(args.title),
            centerTitle: true,
          ),
          body: ListView.builder(
            itemCount: args.hadethDetails.text.length,
            itemBuilder: (c, index) {
              return Container(
                padding: EdgeInsets.all(10),
                margin: EdgeInsets.all(50),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Center(
                  child: Text(
                    args.hadethDetails.text[index],
                    style: TextStyle(fontSize: 25),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class hadethArgs {
  String title;
  HadethDetails hadethDetails;

  hadethArgs({required this.title, required this.hadethDetails});
}
