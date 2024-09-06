import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:islamy/my_theme.dart';
import 'package:islamy/sura_view.dart';

class moshaf_home extends StatelessWidget {
  moshaf_home({Key? key}) : super(key: key);

  static const String routename = "moshaf";

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(child: Image.asset("assets/images/staricon.png")),
        Divider(
          color: mytheme.colorGold,
          thickness: 2,
        ),
        Text(
          "اسم السورة ",
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        Divider(
          color: mytheme.colorGold,
          thickness: 2,
        ),
        Expanded(
          child: ListView.builder(
              itemCount: suraDetails.length,
              itemBuilder: (context, index) {
                return Card(
                  child: ListTile(
                    onTap: () {
                      Navigator.of(context).pushNamed(SuraView.routename,
                          arguments: suraDetailsArgs(
                              name: suraDetails[index]["name"], index: index));
                    },
                    title: Text(suraDetails[index]["name"]!),
                    subtitle: Text(suraDetails[index]["type"]!),
                    trailing: Text(suraDetails[index]["verses"].toString()),




                  ),
                );
              }),
        )
      ],
    );
  }

  List<Map<String, dynamic>> suraDetails = [
    {"name": "الفاتحه", "type": "مكية", "verses": 7},

    {"name": "البقرة", "type": "مدنية", "verses": 286},
    {"name": "آل عمران", "type": "مدنية", "verses": 200},
    {"name": "النساء", "type": "مدنية", "verses": 176},
    {"name": "المائدة", "type": "مدنية", "verses": 120},
    {"name": "الأنعام", "type": "مكية", "verses": 165},
    {"name": "الأعراف", "type": "مكية", "verses": 206},
    {"name": "الأنفال", "type": "مدنية", "verses": 75},
    {"name": "التوبة", "type": "مدنية", "verses": 129},
    {"name": "يونس", "type": "مكية", "verses": 109},
    {"name": "هود", "type": "مكية", "verses": 123},
    {"name": "يوسف", "type": "مكية", "verses": 111},
    {"name": "الرعد", "type": "مدنية", "verses": 43},
    {"name": "إبراهيم", "type": "مكية", "verses": 52},
    {"name": "الحجر", "type": "مكية", "verses": 99},
    {"name": "النحل", "type": "مكية", "verses": 128},
    {"name": "الإسراء", "type": "مكية", "verses": 111},
    {"name": "الكهف", "type": "مكية", "verses": 110},
    {"name": "مريم", "type": "مكية", "verses": 98},
    {"name": "طه", "type": "مكية", "verses": 135},
    {"name": "الأنبياء", "type": "مكية", "verses": 112},
    {"name": "الحج", "type": "مدنية", "verses": 78},
    {"name": "المؤمنون", "type": "مكية", "verses": 118},
    {"name": "النّور", "type": "مدنية", "verses": 64},
    {"name": "الفرقان", "type": "مكية", "verses": 77},
    {"name": "الشعراء", "type": "مكية", "verses": 227},
    {"name": "النّمل", "type": "مكية", "verses": 93},
    {"name": "القصص", "type": "مكية", "verses": 88},
    {"name": "العنكبوت", "type": "مكية", "verses": 69},
    {"name": "الرّوم", "type": "مكية", "verses": 60},
    {"name": "لقمان", "type": "مكية", "verses": 34},
    {"name": "السجدة", "type": "مكية", "verses": 30},
    {"name": "الأحزاب", "type": "مدنية", "verses": 73},
    {"name": "سبأ", "type": "مكية", "verses": 54},
    {"name": "فاطر", "type": "مكية", "verses": 45},
    {"name": "يس", "type": "مكية", "verses": 83},
    {"name": "الصافات", "type": "مكية", "verses": 182},
    {"name": "ص", "type": "مكية", "verses": 88},
    {"name": "الزمر", "type": "مكية", "verses": 75},
    {"name": "غافر", "type": "مكية", "verses": 85},
    {"name": "فصّلت", "type": "مكية", "verses": 54},
    {"name": "الشورى", "type": "مكية", "verses": 53},
    {"name": "الزخرف", "type": "مكية", "verses": 89},
    {"name": "الدّخان", "type": "مكية", "verses": 59},
    {"name": "الجاثية", "type": "مكية", "verses": 37},
    {"name": "الأحقاف", "type": "مكية", "verses": 35},
    {"name": "محمد", "type": "مدنية", "verses": 38},
    {"name": "الفتح", "type": "مدنية", "verses": 29},
    {"name": "الحجرات", "type": "مدنية", "verses": 18},
    {"name": "ق", "type": "مكية", "verses": 45},
    {"name": "الذاريات", "type": "مكية", "verses": 60},
    {"name": "الطور", "type": "مكية", "verses": 49},
    {"name": "النجم", "type": "مكية", "verses": 62},
    {"name": "القمر", "type": "مكية", "verses": 55},
    {"name": "الرحمن", "type": "مدنية", "verses": 78},
    {"name": "الواقعة", "type": "مكية", "verses": 96},
    {"name": "الحديد", "type": "مدنية", "verses": 29},
    {"name": "المجادلة", "type": "مدنية", "verses": 22},
    {"name": "الحشر", "type": "مدنية", "verses": 24},
    {"name": "الممتحنة", "type": "مدنية", "verses": 13},
    {"name": "الصف", "type": "مدنية", "verses": 14},
    {"name": "الجمعة", "type": "مدنية", "verses": 11},
    {"name": "المنافقون", "type": "مدنية", "verses": 11},
    {"name": "التغابن", "type": "مدنية", "verses": 18},
    {"name": "الطلاق", "type": "مدنية", "verses": 12},
    {"name": "التحريم", "type": "مدنية", "verses": 12},
    {"name": "الملك", "type": "مكية", "verses": 30},
    {"name": "القلم", "type": "مكية", "verses": 52},
    {"name": "الحاقة", "type": "مكية", "verses": 52},
    {"name": "المعارج", "type": "مكية", "verses": 44},
    {"name": "نوح", "type": "مكية", "verses": 28},
    {"name": "الجن", "type": "مكية", "verses": 28},
    {"name": "المزّمّل", "type": "مكية", "verses": 20},
    {"name": "المدّثر", "type": "مكية", "verses": 56},
    {"name": "القيامة", "type": "مكية", "verses": 40},
    {"name": "الإنسان", "type": "مدنية", "verses": 31},
    {"name": "المرسلات", "type": "مكية", "verses": 50},
    {"name": "النبأ", "type": "مكية", "verses": 40},
    {"name": "النازعات", "type": "مكية", "verses": 46},
    {"name": "عبس", "type": "مكية", "verses": 42},
    {"name": "التكوير", "type": "مكية", "verses": 29},
    {"name": "الإنفطار", "type": "مكية", "verses": 19},
    {"name": "المطفّفين", "type": "مكية", "verses": 36},
    {"name": "الإنشقاق", "type": "مكية", "verses": 25},
    {"name": "البروج", "type": "مكية", "verses": 22},
    {"name": "الطارق", "type": "مكية", "verses": 17},
    {"name": "الأعلى", "type": "مكية", "verses": 19},
    {"name": "الغاشية", "type": "مكية", "verses": 26},
    {"name": "الفجر", "type": "مكية", "verses": 30},
    {"name": "البلد", "type": "مكية", "verses": 20},
    {"name": "الشمس", "type": "مكية", "verses": 15},
    {"name": "الليل", "type": "مكية", "verses": 21},
    {"name": "الضحى", "type": "مكية", "verses": 11},
    {"name": "الشرح", "type": "مكية", "verses": 8},
    {"name": "التين", "type": "مكية", "verses": 8},
    {"name": "العلق", "type": "مكية", "verses": 19},
    {"name": "القدر", "type": "مكية", "verses": 5},
    {"name": "البينة", "type": "مدنية", "verses": 8},
    {"name": "الزلزلة", "type": "مدنية", "verses": 8},
    {"name": "العاديات", "type": "مكية", "verses": 11},
    {"name": "القارعة", "type": "مكية", "verses": 11},
    {"name": "التكاثر", "type": "مكية", "verses": 8},
    {"name": "العصر", "type": "مكية", "verses": 3},
    {"name": "الهمزة", "type": "مكية", "verses": 9},
    {"name": "الفيل", "type": "مكية", "verses": 5},
    {"name": "قريش", "type": "مكية", "verses": 4},
    {"name": "الماعون", "type": "مكية", "verses": 7},
    {"name": "الكوثر", "type": "مكية", "verses": 3},
    {"name": "الكافرون", "type": "مكية", "verses": 6},
    {"name": "النصر", "type": "مدنية", "verses": 3},
    {"name": "المسد", "type": "مكية", "verses": 5},
    {"name": "الإخلاص", "type": "مكية", "verses": 4},
    {"name": "الفلق", "type": "مكية", "verses": 5},
    {"name": "الناس", "type": "مكية", "verses": 6},
  ];
}
