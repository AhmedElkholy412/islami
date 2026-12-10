import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami/core/app_size.dart';

import '../../../../../../core/app_assets.dart';
import '../../../../../../core/app_color.dart';
import '../../../../../../core/app_styles.dart';

class HadithCard extends StatefulWidget {
  final int hadithNumber;

  const HadithCard({super.key, required this.hadithNumber});

  @override
  State<HadithCard> createState() => _HadithCardState();
}

class _HadithCardState extends State<HadithCard> {
  List<String> verses = [];
  bool isLoaded = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getHadithDetails();
  }

  @override
  Widget build(BuildContext context) {
    var height = context.height;
    return Container(
      width: MediaQuery.of(context).size.width,
      margin: EdgeInsets.only(right: 12.0, left: 12.0, bottom: 15.0),
      decoration: BoxDecoration(
        color: AppColor.gold,
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: AssetImage(AppAssets.groupH),
          //fit: BoxFit.fill
        ),
      ),
      child: verses.isEmpty
          ? Center(child: CircularProgressIndicator(color: AppColor.gold))
          : SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.only(top: 45.0, left: 30, right: 30),
                child: Column(
                  spacing: height * 0.02,
                  children: [
                    Text(
                      verses[0],
                      textAlign: TextAlign.center,
                      textDirection: TextDirection.rtl,
                      style: AppStyles.bold24Black,
                    ),
                    Text(
                      verses.sublist(1).join(' '),
                      textAlign: TextAlign.center,
                      textDirection: TextDirection.rtl,
                      style: AppStyles.bold16Black,
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Future<void> getHadithDetails() async {
    String content = await rootBundle.loadString(
      "assets/files/Hadeeth/h${widget.hadithNumber}.txt",
    );
    setState(() {
      verses = content
          .split('\n')
          .map((line) => line.trim())
          .where((line) => line.isNotEmpty)
          .toList();
    });
  }
}
