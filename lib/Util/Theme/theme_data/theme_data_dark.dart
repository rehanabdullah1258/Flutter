import 'package:azkar/Constant/string.dart';
import 'package:azkar/Presentation/Shared/component.dart';
import 'package:flutter/material.dart';
import '../app_color/app_color_dark.dart';

ThemeData getThemeDataDark()=>ThemeData(
  scaffoldBackgroundColor: Colors.black38,


  primaryColor: AppColorsDark.primaryColor,
  primarySwatch:buildMaterialColor(darkGreen),

  appBarTheme:  AppBarTheme(
      elevation: 3,
      toolbarHeight: 90,
      centerTitle: true,

      iconTheme: const IconThemeData(
          color: Colors.brown
          ,size: 50
      ),

      color: Colors.black54 ??Colors.teal[400]
  ),

  textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
          foregroundColor:MaterialStateProperty.all(
              Colors.black
          ),
          backgroundColor:MaterialStateProperty.all(
              AppColorsDark.textButtonColor
          )
      )
  ),
  switchTheme: SwitchThemeData(
      trackColor: MaterialStateProperty.all(Colors.orange[50]),
      thumbColor: MaterialStateProperty.all(Colors.brown),
      trackOutlineColor: MaterialStateProperty.all(Colors.orange[50]),
      splashRadius: 1,
      materialTapTargetSize: MaterialTapTargetSize.padded
      ,mouseCursor: MaterialStateProperty.all(
      MouseCursor.defer)
  ),
  textTheme: const TextTheme(
      displayLarge:TextStyle(
          fontWeight: FontWeight.w900,
          fontSize: 20,
          color: Colors.deepOrange
      ),
      displayMedium: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 20,
          color: Colors.pink
      )
  ),
  iconTheme: IconThemeData(
    color: Colors.blue[300],
    size: 50,
  ),
bottomNavigationBarTheme: BottomNavigationBarThemeData(
  backgroundColor: Colors.black54,
)

);