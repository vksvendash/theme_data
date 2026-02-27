import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:theme/themes.dart';

void main(){
  runApp(FirstApp());
}

class FirstApp extends StatefulWidget {
  const FirstApp({super.key});

  @override
  State<FirstApp> createState() => _FirstAppState();
}

class _FirstAppState extends State<FirstApp> {
  ThemeMode _themeMode = ThemeMode.system;
  void _onToggle(){
    setState(() {
      if(_themeMode == ThemeMode.dark) {
        _themeMode = ThemeMode.light;
      }
      else {
        _themeMode = ThemeMode.dark;
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        appBarTheme: AppBarTheme(backgroundColor: Color(0xff3399ff)),
        brightness: Brightness.light,
          drawerTheme: DrawerThemeData(backgroundColor: Colors.white),
      ),
      darkTheme: ThemeData(
        appBarTheme: AppBarTheme(backgroundColor: Color(0xff4d4d4d)),
          brightness: Brightness.dark,
          drawerTheme: DrawerThemeData(backgroundColor: Colors.black)
      ),
      themeMode: _themeMode,
      home: ThemeDataScreen(onToggleTheme: _onToggle)
    );
  }
}







