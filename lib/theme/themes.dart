import 'package:flutter/material.dart';
import 'package:chi_ui_kit/chi_ui_kit.dart';

class AppTheme {
  ThemeData? lightTheme;
  ThemeData? darkTheme;
  String? name;

  AppTheme.ecommerce() {
    name = "e-commerce";
    lightTheme = ThemeData(
      fontFamily: 'Inter',
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: Colors.white,
      scaffoldBackgroundColor: Colors.white,
      colorScheme: const ColorScheme.light().copyWith(
        primary: Colors.black,
        secondary: Colors.white,
        surface: Colors.white,
      ),
      iconTheme: const IconThemeData(color: Colors.black),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(foregroundColor: Colors.black),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.white,
        unselectedIconTheme: IconThemeData(color: Colors.black38),
        selectedIconTheme: IconThemeData(color: Colors.black),
      ),
      cardColor: Colors.grey[200],
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: Colors.black,
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          fixedSize: const Size(double.infinity, 48),
          maximumSize: const Size(double.infinity, 48),
          minimumSize: const Size(double.infinity, 48),
          shape: const StadiumBorder(),
          disabledBackgroundColor: Colors.black.withOpacity(0.5),
        ),
      ),
      // appBarTheme: const AppBarTheme(
      //   backgroundColor: Colors.white,
      //   foregroundColor: Colors.white,
      //   titleTextStyle: TextStyle(color: Colors.black),
      //   iconTheme: IconThemeData(color: Colors.black),
      //   actionsIconTheme: IconThemeData(color: Colors.black),
      // ),
      navigationBarTheme: const NavigationBarThemeData(
        backgroundColor: Colors.white,
        indicatorColor: Colors.black,
      ),
      extensions: <ThemeExtension<CHITheme>>{
        CHITheme(
          primaryColor: Colors.black,
          primaryLightColor: Colors.white,
          secondryColor: const Color(0xff4F71AF),
          secondryLightColor: const Color(0xffF3F7FF),
          accentColor: const Color(0xffF2DA5F),
          selectedItemColor: Colors.blue[900],
          cardColor: Colors.white,
          actionButtonColor: const Color(0xff4F71AF),
          borderColor: Colors.grey,
          invertColor: Colors.black,
        ),
      },
    );
    darkTheme = ThemeData(
      fontFamily: 'Inter',
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: const Color.fromRGBO(153, 144, 255, 1),
      scaffoldBackgroundColor: Colors.black,
      colorScheme: const ColorScheme.dark().copyWith(
        primary: const Color.fromRGBO(153, 144, 255, 1),
        secondary: Colors.black,
        surface: Colors.black,
      ),
      iconTheme: const IconThemeData(color: Colors.white),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(foregroundColor: Colors.white),
      ),
      cardColor: Colors.grey,
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.black,
        unselectedIconTheme: IconThemeData(color: Colors.white38),
        selectedIconTheme: IconThemeData(color: Colors.white),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color.fromRGBO(153, 144, 255, 1),
          foregroundColor: Colors.white),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: Colors.black,
        surfaceTintColor: Colors.transparent,
      ),
      dropdownMenuTheme: const DropdownMenuThemeData(
          inputDecorationTheme: InputDecorationTheme(
              fillColor: Color.fromRGBO(55, 65, 81, 1), filled: true)),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
            elevation: 0,
            backgroundColor: const Color.fromRGBO(153, 144, 255, 1),
            foregroundColor: Colors.white,
            fixedSize: const Size(double.infinity, 48),
            maximumSize: const Size(double.infinity, 48),
            minimumSize: const Size(double.infinity, 48),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            disabledBackgroundColor: Colors.white.withOpacity(0.5),
            textStyle: const TextStyle(color: Colors.white)),
      ),
      textButtonTheme: TextButtonThemeData(
        style: ElevatedButton.styleFrom(
          foregroundColor: const Color.fromRGBO(153, 144, 255, 1),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: ElevatedButton.styleFrom(
          foregroundColor: const Color.fromRGBO(153, 144, 255, 1),
          side: const BorderSide(color: Color.fromRGBO(153, 144, 255, 1)),
          shape: const StadiumBorder(),
        ),
      ),
      navigationBarTheme: const NavigationBarThemeData(
          // indicatorColor: Colors.white,
          indicatorColor: Color.fromRGBO(198, 196, 255, 1)),
      extensions: <ThemeExtension<CHITheme>>{
        CHITheme(
          primaryColor: const Color.fromRGBO(153, 144, 255, 1),
          primaryLightColor: Colors.black,
          secondryColor: const Color(0xff4F71AF),
          secondryLightColor: const Color(0xffF3F7FF),
          accentColor: const Color.fromRGBO(153, 144, 255, 1),
          selectedItemColor: Colors.blue[900],
          cardColor: Colors.black,
          actionButtonColor: const Color(0xff4F71AF),
          borderColor: Colors.grey[850],
          invertColor: Colors.white,
        ),
      },
    );
  }
}
