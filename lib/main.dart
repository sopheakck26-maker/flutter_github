import 'package:flutter/material.dart';
import 'package:flutter_design_ui/pages/instagram_home_page.dart';
import 'package:flutter_design_ui/view/home_view.dart';
import 'package:flutter_design_ui/view/layout_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(

     debugShowCheckedModeBanner: false,
      home: InstagramHomePage(),
    );
  }
}

