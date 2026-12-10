import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import '../../../../../../core/app_assets.dart';
import '../../../../../../core/app_color.dart';
import '../../../../../../core/app_size.dart';
import '../../../../../../core/app_styles.dart';

class MostRecentWidget extends StatelessWidget {
  const MostRecentWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var height = context.height;
    var width = context.width;
    return Column(
      spacing: height*0.01,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Most Recent", style: AppStyles.bold16White),
        SizedBox(
          height: height*0.17,
          child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return Container(
                  decoration: BoxDecoration(
                    color: AppColor.gold,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: width*0.04 , vertical: height*0.01),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: height*0.01,
                          children: [
                            Text("Al-Fatiha", style: AppStyles.bold24Black),
                            Text("الفاتحه", style: AppStyles.bold24Black),
                            Text("10 verses", style: AppStyles.bold14Black),
                          ],
                        ),
                      ),
                      Image.asset(AppAssets.mostRecent),
                    ]
                  )
                );
              },
              separatorBuilder: (context, index) {
                return SizedBox(width: width*0.03,);
              } ,
              itemCount: 20
          ),
        )
      ],
    );
  }
}
