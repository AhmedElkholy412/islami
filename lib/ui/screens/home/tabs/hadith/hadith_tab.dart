import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami/core/app_color.dart';
import 'package:islami/core/app_size.dart';
import 'package:islami/ui/screens/home/tabs/hadith/widget/hadith_card.dart';

import '../../../../../core/app_assets.dart';
import '../../../../../core/app_styles.dart';

class HadithTab extends StatelessWidget {
  const HadithTab({super.key});

  @override
  Widget build(BuildContext context) {
    var height = context.height;
    var width = context.width;
    return CarouselSlider.builder(
      options: CarouselOptions(
        height: height*0.66,
        initialPage: 0,
        enableInfiniteScroll: true,
        reverse: false,
        enlargeCenterPage: true,
        enlargeFactor: 0.2,
        //onPageChanged: callbackFunction,
        scrollDirection: Axis.horizontal,
      ),
      itemCount: 50,
      itemBuilder: (BuildContext context, int index, int realIndex) {
        return HadithCard(
          hadithNumber: index + 1,
        );
      },
    );
  }
}
