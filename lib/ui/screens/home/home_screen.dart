import 'package:flutter/material.dart';
import 'package:islami/core/app_size.dart';
import 'package:islami/ui/screens/home/tabs/hadith/hadith_tab.dart';
import 'package:islami/ui/screens/home/tabs/quran/quran_tab.dart';
import 'package:islami/ui/screens/home/tabs/radio/radio_tab.dart';
import 'package:islami/ui/screens/home/tabs/sebha/sebha_tab.dart';
import 'package:islami/ui/screens/home/tabs/time/time_tab.dart';
import '../../../core/app_assets.dart';
import '../../../core/app_color.dart';
import '../../../core/app_styles.dart';

class HomeScreen extends StatefulWidget {
  static const String homeScreen = 'home_screen';
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  List<Widget> tabList = [
    QuranTab(),
    HadithTab(),
    SebhaTab(),
    RadioTab(),
    TimeTab(),
  ];
  List<String> backGroundImages = [
    AppAssets.quranBg,
    AppAssets.hadithBg,
    AppAssets.ssebhaBg,
    AppAssets.radioBg,
    AppAssets.timeBg,
  ];

  @override
  Widget build(BuildContext context) {
    var height = context.height;
    var width = context.width;
    return Scaffold(
      backgroundColor: AppColor.transparent,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          currentIndex = index;
          setState(() {});
        },
        backgroundColor: AppColor.gold,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColor.white,
        unselectedItemColor: AppColor.black,
        selectedLabelStyle: AppStyles.bold12White,
        showUnselectedLabels: false,
        items: [
          _buildBottomNavigationBarItem(
            iconPath: AppAssets.iconQuran,
            label: "Quran",
            index: 0,
          ),
          _buildBottomNavigationBarItem(
            iconPath: AppAssets.iconHadith,
            label: "Hadith",
            index: 1,
          ),
          _buildBottomNavigationBarItem(
            iconPath: AppAssets.iconSebha,
            label: "Sebha",
            index: 2,
          ),
          _buildBottomNavigationBarItem(
            iconPath: AppAssets.iconRadio,
            label: "Radio",
            index: 3,
          ),
          _buildBottomNavigationBarItem(
            iconPath: AppAssets.iconTime,
            label: "Time",
            index: 4,
          ),
        ],
      ),
      body: Stack(
        children: [
          Image.asset(
            backGroundImages[currentIndex],
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.fill,
          ),
          SafeArea(
            child: Column(
              spacing: height*0.02,
              children: [
                Image.asset(AppAssets.logo),
                Expanded(child: tabList[currentIndex])],
            ),
          ),
        ],
      ),
    );
  }

  BottomNavigationBarItem _buildBottomNavigationBarItem({
    required String iconPath,
    required String label,
    required int index,
  }) {
    return BottomNavigationBarItem(
      icon: currentIndex == index
          ? Container(
              padding: EdgeInsets.symmetric(horizontal: context.width*0.06, vertical: context.height*0.01),
              decoration: BoxDecoration(
                color: AppColor.blackBg,
                borderRadius: BorderRadius.circular(66),
              ),
              child: ImageIcon(AssetImage(iconPath)),
            )
          : ImageIcon(AssetImage(iconPath)),
      label: label,
    );
  }
}
