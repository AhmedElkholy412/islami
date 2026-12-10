import 'package:flutter/material.dart';
import 'package:islami/core/app_size.dart';
import 'package:islami/model/quran_resources.dart';
import 'package:islami/ui/screens/home/tabs/quran/widget/sura_item.dart';

import '../../../../../../core/app_color.dart';
import '../../../../../../core/app_routes.dart';
import '../../../../../../core/app_styles.dart';

class SuraListWidget extends StatelessWidget {
  final String searchText;
  SuraListWidget({super.key, required this.searchText});


  String normalize(String text) {
    return text
        .replaceAll(RegExp(r'[\u064B-\u065F\u0670\u0640]'), '')
        .replaceAll(RegExp(r'[أإآٱ]'), 'ا')
        .replaceAll('ى', 'ي')
        .replaceAll('ة', 'ه')
        .toLowerCase()
        .trim();
  }

  List<int> get filteredIndexes {
    final query = normalize(searchText);
    final all = List<int>.generate(QuranResources().ayaNumber.length, (i) => i);

    if (query.isEmpty) return all;

    return all.where((i) {
      final arabic = normalize(QuranResources().arabicQuranSuraList[i]);
      final english = QuranResources().englishQuranSuraList[i].toLowerCase();
      return arabic.startsWith(query) || english.startsWith(query);
    }).toList();
  }


  @override
  Widget build(BuildContext context) {
    var height = context.height;
    var width = context.width;
    final indexes = filteredIndexes;
    return Column(
      spacing: height*0.01,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Sura List", style: AppStyles.bold16White),
        ListView.separated(
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemBuilder: (BuildContext context, int i) {
            final realIndex = indexes[i];
            return InkWell(
                onTap: (){
                  Navigator.pushNamed(context, AppRoutes.suraDetailsRouteName,
                      arguments: realIndex);
                },
                child: SuraItem(index: realIndex,));
          },
          separatorBuilder: (BuildContext context, int index) {
            return Divider(
              color: AppColor.white,
              thickness: 2,
              height: height * 0.03,
              indent: width * 0.07,
              endIndent: width * 0.07,
            );
          },
          itemCount: indexes.length,
        )
      ],
    );
  }
}
