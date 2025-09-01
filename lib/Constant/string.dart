import 'package:azkar/Presentation/screens/page1.dart';
import 'package:azkar/Presentation/screens/page2.dart';
import 'package:azkar/Presentation/screens/page3.dart';
import 'package:flutter/material.dart';

List<String> appBarTitle= ['أذكار المسلم', 'المسبحه', 'حلقة الذكر',];
List<Widget> pageScreens=[Page1(),  Page2(),  Page3()];
int currentIndex=0;
GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

Color yellow= const Color(0XFFFFF1DC);
Color green= const Color(0XFF3A98B9);
 Color black =const Color(0XFF393E46);
 Color darkGreen=const Color(0XFF3A98B9);
Color blue=const Color(0XFFEEE0C9);
