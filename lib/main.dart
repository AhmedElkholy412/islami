import 'package:flutter/material.dart';
import 'package:islami/ui/screens/home/home_screen.dart';
import 'package:islami/ui/screens/introduction_screen.dart';
import 'package:islami/ui/screens/sura_details_screen/sura_details_screen.dart';

import 'core/app_routes.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
        initialRoute: AppRoutes.introductionRouteName,
        routes: {
          AppRoutes.introductionRouteName: (context) => IntroductionScreen1(),
          AppRoutes.homeRouteName: (context) => HomeScreen(),
          AppRoutes.suraDetailsRouteName: (context) => SuraDetailsScreen(),
        },
    );
  }
}

