import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami/core/app_color.dart';
import 'package:islami/model/radio_model.dart';
import 'package:islami/ui/screens/home/tabs/radio/widget/radio_card.dart';
import 'package:islami/ui/screens/home/tabs/radio/widget/reciters_card.dart';

import '../../../../../model/reciters_model.dart';

class RadioTab extends StatelessWidget {
  const RadioTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: DefaultTabController(
        length: 2,
        child: Column(
          spacing: 10,
          children: [
            Container(
              height: 45,
              decoration: BoxDecoration(
                color: AppColor.blackBg,
                borderRadius: BorderRadius.circular(16),
              ),
              child: TabBar(
                dividerColor: AppColor.transparent,
                indicatorSize: TabBarIndicatorSize.tab,
                splashFactory: NoSplash.splashFactory,
                indicator: BoxDecoration(
                  color: AppColor.gold,
                  borderRadius: BorderRadius.circular(16),
                ),
                labelColor: AppColor.black,
                unselectedLabelColor: AppColor.white,
                tabs: [
                  Tab(text: 'Radio'),
                  Tab(text: 'Reciters'),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  ListView.separated(
                    separatorBuilder: (BuildContext context, int index) =>
                        SizedBox(height: 10),
                    itemCount: radioList.length,
                    itemBuilder: (context, index) {
                      return RadioCard(name: radioList[index].name);
                    },
                  ),
                  ListView.separated(
                    separatorBuilder: (BuildContext context, int index) =>
                        SizedBox(height: 10),
                    itemCount: recitersList.length,
                    itemBuilder: (context, index) {
                      return RecitersCard(name: recitersList[index].name);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
