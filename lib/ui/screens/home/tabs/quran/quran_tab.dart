import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami/model/quran_resources.dart';
import 'package:islami/ui/screens/home/tabs/quran/widget/most_recent_widget.dart';
import 'package:islami/ui/screens/home/tabs/quran/widget/search_widget.dart';
import 'package:islami/ui/screens/home/tabs/quran/widget/sura_list_widget.dart';
import '../../../../../core/app_size.dart';


class QuranTab extends StatefulWidget {
  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  String searchText = "";

  @override
  Widget build(BuildContext context) {
    var height = context.height;
    var width = context.width;
    return Padding(
      padding: EdgeInsets.symmetric(
          horizontal: width * 0.04
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: height * 0.02,
          children: [
            SearchWidget(
              onChanged: (text) {
                setState(() {
                  searchText = text;
                });
              },
            ),
            MostRecentWidget(),
            SuraListWidget(searchText: searchText,),
          ]
        ),
      ),
    );
  }
}
