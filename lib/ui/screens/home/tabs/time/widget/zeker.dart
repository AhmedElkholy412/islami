import 'package:flutter/material.dart';
import '../../../../../../core/app_color.dart';
import '../../../../../../core/app_styles.dart';
import '../../../../../../model/zeker_model.dart';

class Zeker extends StatelessWidget {
  const Zeker({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: zekerList.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 15,
        mainAxisSpacing: 15,
        childAspectRatio: 185 / 259,
      ),
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColor.gold, width: 2),
            borderRadius: BorderRadius.circular(20),
            image: DecorationImage(image: AssetImage(zekerList[index].image)),
          ),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 5),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Text(zekerList[index].name, style: AppStyles.bold20White),
            ),
          ),
        );
      },
    );
  }
}
