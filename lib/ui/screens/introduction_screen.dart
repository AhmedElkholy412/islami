import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';

import '../../core/app_color.dart';
import 'home/home_screen.dart';

class IntroductionScreen1 extends StatelessWidget {
  static const String introductionScreen = 'introduction_screen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IntroductionScreen(
        globalBackgroundColor: AppColor.black,
        globalHeader: SafeArea(
            child: Align(
                alignment: Alignment.topCenter,
                child: Image.asset("assets/images/header1.png"))),
        pages: listPagesViewModel,
        back: const Text(
          "Back",
          style: TextStyle(fontWeight: FontWeight.bold, color: AppColor.gold),
        ),
        next: const Text(
          "Next",
          style: TextStyle(fontWeight: FontWeight.bold, color: AppColor.gold),
        ),
        done: const Text(
          "Finish",
          style: TextStyle(fontWeight: FontWeight.bold, color: AppColor.gold),
        ),
        showNextButton: true,
        showDoneButton: true,
        showBackButton: true,
        onDone: () {
          Navigator.pushReplacementNamed(context, HomeScreen.homeScreen);
        },
        dotsDecorator: DotsDecorator(
          size: const Size.square(10.0),
          activeSize: const Size(20.0, 10.0),
          activeColor: AppColor.gold,
          color: AppColor.grey,
          spacing: const EdgeInsets.symmetric(horizontal: 3.0),
          activeShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25.0),
          ),
        ),
      ),
    );
  }

  late List<PageViewModel> listPagesViewModel = [
    PageViewModel(
      title: "Welcome To Islmi App",
      body: "",
      image: Image.asset("assets/images/1.png"),
      decoration: decoration(),
    ),
    PageViewModel(
      title: "Welcome To Islami",
      body: "We Are Very Excited To Have You In Our Community",
      image: Image.asset("assets/images/2.png"),
      decoration: decoration(),
    ),
    PageViewModel(
      title: "Reading the Quran",
      body: "Read, and your Lord is the Most Generous",
      image: Image.asset("assets/images/3.png"),
      decoration: decoration(),
    ),
    PageViewModel(
      title: "Bearish",
      body: "Praise the name of your Lord, the Most High",
      image: Image.asset("assets/images/4.png"),
      decoration: decoration(),
    ),
    PageViewModel(
      title: "Holy Quran Radio",
      body:
          "You can listen to the Holy Quran Radio through the application for free and easily",
      image: Image.asset("assets/images/5.png"),
      decoration: decoration(),
    ),
  ];

  PageDecoration decoration() {
    return PageDecoration(
      titleTextStyle: const TextStyle(
        color: AppColor.gold,
        fontSize: 21.0,
        fontWeight: FontWeight.bold,
      ),
      bodyTextStyle: const TextStyle(
        fontSize: 16.0,
        color: AppColor.gold,
        fontWeight: FontWeight.bold,
      ),
      imagePadding: EdgeInsets.zero,
      imageFlex: 6,
      titlePadding: EdgeInsets.only(bottom: 5,),
      bodyPadding: EdgeInsets.only(bottom: 0),
    );
  }
}
