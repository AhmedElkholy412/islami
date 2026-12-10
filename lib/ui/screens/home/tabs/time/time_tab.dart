import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami/ui/screens/home/tabs/time/widget/Carousel_pray_time.dart';
import 'package:islami/ui/screens/home/tabs/time/widget/zeker.dart';
import '../../../../../core/app_assets.dart';
import '../../../../../core/app_color.dart';
import '../../../../../core/app_size.dart';
import '../../../../../core/app_styles.dart';


class TimeTab extends StatelessWidget {
  const TimeTab({super.key});

  @override
  Widget build(BuildContext context) {
    var height = context.height;
    var width = context.width;
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          spacing: height * 0.02,
          children: [
            Container(
              height: height * 0.313,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColor.darkGold,
                borderRadius: BorderRadius.circular(40),
                image: DecorationImage(
                  image: AssetImage(AppAssets.timeCard),
                  fit: BoxFit.fitWidth,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            children: [
                              Text("16 Jul,", style: AppStyles.bold16White1),
                              Text("2024", style: AppStyles.bold16White1),
                            ],
                          ),
                          Column(
                            children: [
                              Text("Pray Time", style: AppStyles.bold20Black70),
                              Text("Tuesday", style: AppStyles.bold20Black90),
                            ],
                          ),
                          Column(
                            children: [
                              Text("09 Muh,", style: AppStyles.bold16White1),
                              Text("1446", style: AppStyles.bold16White1),
                            ],
                          ),
                        ],
                      ),
                    ),
                    CarouselPrayTime(),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        RichText(
                          text: TextSpan(
                            text: "Next Pray ",
                            style: AppStyles.bold20Black70,
                            children: [
                              TextSpan(
                                text: " - 02:32",
                                style: AppStyles.bold20Black90,
                              ),
                            ],
                          ),
                        ),
                        Align(
                          alignment: Alignment(0.9, 0),
                          child: Icon(
                            CupertinoIcons.volume_off,
                            color: AppColor.black90,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Text('الاذكار', style: AppStyles.bold20White),
            Zeker(),
            SizedBox(height: height * 0.01),
          ],
        ),
      ),
    );
  }
}
