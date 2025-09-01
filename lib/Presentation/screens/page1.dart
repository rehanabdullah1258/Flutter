import 'package:azkar/Presentation/Shared/component.dart';
import 'package:azkar/Util/SharedPrefrences/casheHelper.dart';
import 'package:flutter/material.dart';

class Page1 extends StatefulWidget {
  Page1({Key? key}) : super(key: key);

  @override
  State<Page1> createState() => _Page1State();
}

class _Page1State extends State<Page1> {
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
          // appBar: AppBar(
          //   title: Text(
          //     "أذكار المسلم",
           //    style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
          //   ),
          //   centerTitle: true,
          //   backgroundColor: Colors.blue[300],
          //   toolbarHeight: 150.0,
          //   shadowColor: Colors.blue[300],
          // ),
          //backgroundColor: Colors.orange[50],
          body: ListView(
            children: [
              defaulteListContainer(name: 'أذكار الصباح', icon: Icons.sunny),
              defaulteListContainer(
                name: 'أذكار المساء ',
                icon: Icons.mode_night,
              ),
              defaulteListContainer(name: 'أذكار المسجد', icon: Icons.mosque),
              defaulteListContainer(
                name: 'أذكار الإستيقاظ',
                icon: Icons.bed,
              ),
              defaulteListContainer(
                  name: 'أذكار النوم', icon: Icons.bedtime_off_sharp),
              defaulteListContainer(
                  name: 'أذكار الصلاة', icon: Icons.clean_hands_outlined),
            ],
          )),
    );
  }
}