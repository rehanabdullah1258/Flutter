import 'package:azkar/Presentation/Shared/component.dart';
import 'package:azkar/Util/Theme/app_color/app_color_light.dart';
import 'package:flutter/material.dart';
import '../../../Constant/string.dart';
//import 'package:flutter_theme/core/global/theme/app_color/app_color_light.dart';

ThemeData getThemeDataLight()=>ThemeData(
  scaffoldBackgroundColor: yellow,

  primaryColor: AppColorsLight.primaryColor,
  primarySwatch:buildMaterialColor(green)  ,
  appBarTheme:  AppBarTheme(
      elevation: 0,
      toolbarHeight: 90,
      centerTitle: true,
      iconTheme: const IconThemeData(
          color: Color(0XFFA7D397)
          ,size: 30
      ),
      color: AppColorsLight.appBarColor ?? Colors.green,
  ),
  textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
          foregroundColor:MaterialStateProperty.all(
              AppColorsLight.textButtonColor
          ),
          backgroundColor:MaterialStateProperty.all(
              Colors.indigo[100]
          )
      )
  ),
  switchTheme: SwitchThemeData(
      trackColor: MaterialStateProperty.all(blue),
      thumbColor: MaterialStateProperty.all(yellow),
      trackOutlineColor: MaterialStateProperty.all(Colors.black54),
      splashRadius: 1

      ,mouseCursor: MaterialStateProperty.all(
      MouseCursor.defer)
  ),
  textTheme: const TextTheme(
      displayLarge:TextStyle(
          fontWeight: FontWeight.w900,
          fontSize: 20,
          color: Colors.white,
      ),
      displayMedium: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 20,
          color: Colors.white
      )
  ),
  iconTheme: IconThemeData(
    color: Color(0XFFA7D397),
    size: 30,
  ),

    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: green,
    )
);