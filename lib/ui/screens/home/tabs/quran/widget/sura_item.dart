import 'package:flutter/material.dart';
import 'package:islami/core/app_assets.dart';

import '../../../../../../core/app_color.dart';
import '../../../../../../core/app_size.dart';
import '../../../../../../core/app_styles.dart';
import '../../../../../../model/quran_resources.dart';

class SuraItem extends StatelessWidget {
  final int index;
  const SuraItem({super.key,required this.index});

  @override
  Widget build(BuildContext context) {
    var height = context.height;
    var width = context.width;
    return Row(
      spacing: width * 0.04,
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            Image.asset(AppAssets.vector),
            Text('${index + 1}' , style: AppStyles.bold14White,)
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(QuranResources().englishQuranSuraList[index], style: AppStyles.bold20White,),
            Text('${QuranResources().ayaNumber[index]} Verses', style: AppStyles.bold14White,)
          ],
        ),
        Spacer(),
        Text(QuranResources().arabicQuranSuraList[index], style: AppStyles.bold20White,)
      ],
    );
  }
}
