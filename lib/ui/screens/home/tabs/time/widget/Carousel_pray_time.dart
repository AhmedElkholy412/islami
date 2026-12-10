import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import '../../../../../../core/app_color.dart';
import '../../../../../../core/app_size.dart';
import '../../../../../../core/app_styles.dart';
import '../../../../../../model/pray_time.dart';

class CarouselPrayTime extends StatelessWidget {
  const CarouselPrayTime({super.key});

  @override
  Widget build(BuildContext context) {
    var height = context.height;
    var width = context.width;
    return CarouselSlider.builder(
      options: CarouselOptions(
        viewportFraction: 0.28,
        height: height * 0.14,
        initialPage: 0,
        enableInfiniteScroll: true,
        reverse: true,
        enlargeCenterPage: false,
        //onPageChanged: callbackFunction,
        scrollDirection: Axis.horizontal,
      ),
      itemCount: 5,
      itemBuilder:
          (BuildContext context, int index, int realIndex) {
        final prayTime = prayTimes[index];
        return Container(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.04,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              colors: [AppColor.black, AppColor.gold],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                prayTime.name,
                style: AppStyles.bold16White,
              ),
              Text(
                prayTime.time,
                style: AppStyles.bold20White,
              ),
              Text(
                prayTime.period,
                style: AppStyles.bold16White,
              ),
            ],
          ),
        );
      },
    );
  }
}
