import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:theme/themesui/googlepaytheme.dart';

void main(){
  runApp(GoogleTheme());
}

class GoogleTheme extends StatefulWidget {
  const GoogleTheme({super.key});

  @override
  State<GoogleTheme> createState() => _GoogleThemeState();
}

class _GoogleThemeState extends State<GoogleTheme> {
  ThemeMode _themeMode=ThemeMode.system;

  void _toggletheme(){
    setState(() {
      if(_themeMode==ThemeMode.dark){
        _themeMode=ThemeMode.light;
      }
      else{
        _themeMode=ThemeMode.dark;
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: GooglePay(toggleTheme: _toggletheme),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        appBarTheme: AppBarTheme(backgroundColor: Colors.red)
      ),
      darkTheme: ThemeData(
        appBarTheme: AppBarTheme(backgroundColor: Colors.green)
      ),
      themeMode: _themeMode,
    );
  }
}

