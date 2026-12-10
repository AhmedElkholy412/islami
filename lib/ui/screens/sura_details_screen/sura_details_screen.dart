import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/app_assets.dart';
import '../../../core/app_color.dart';
import '../../../core/app_size.dart';
import '../../../core/app_styles.dart';
import '../../../model/quran_resources.dart';

class SuraDetailsScreen extends StatefulWidget {
  const SuraDetailsScreen({super.key});

  @override
  State<SuraDetailsScreen> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen> {
  //String suraDetails = '';
  List<String> verses = [];
  bool isLoaded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!isLoaded) {
      final index = ModalRoute.of(context)!.settings.arguments as int;
      isLoaded = true;
      getSuraDetails(index);
    }
  }

  @override
  Widget build(BuildContext context) {
    var height = context.height;
    var width = context.width;
    var index = ModalRoute.of(context)!.settings.arguments as int;
    return Scaffold(
      backgroundColor: AppColor.black,
      appBar: AppBar(
        iconTheme: IconThemeData(color: AppColor.gold),
        backgroundColor: AppColor.black,
        scrolledUnderElevation: 0,
        title: Text(
          QuranResources().englishQuranSuraList[index],
          style: AppStyles.bold20Gold,
        ),
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppAssets.group),
            fit: BoxFit.fill,
          ),
        ),
        child: Column(
          spacing: height * 0.07,
          children: [
            Text(
              QuranResources().arabicQuranSuraList[index],
              style: AppStyles.bold24Gold,
            ),
            Expanded(
              child: verses.isEmpty
                  ? Center(
                      child: CircularProgressIndicator(color: AppColor.gold),
                    )
                  : SingleChildScrollView(
                      padding: EdgeInsets.symmetric(horizontal: width * 0.06),
                      child: SizedBox(
                        width: double.infinity,
                        child: Text.rich(
                          TextSpan(
                            children: [
                              for (int i = 0; i < verses.length; i++) ...[
                                TextSpan(text: '${verses[i]} '),
                                TextSpan(
                                  text: '( ${(i + 1)} ) ',
                                  style: AppStyles.bold24Gold,
                                ),
                              ],
                            ],
                          ),
                          textAlign: TextAlign.justify,
                          textDirection: TextDirection.rtl,
                          style: AppStyles.bold24Gold,
                        ),
                      ),
                    ),
            ),
            SizedBox(height: height * 0.06, width: width),
          ],
        ),
      ),
    );
  }

  Future<void> getSuraDetails(int index) async {
    String content = await rootBundle.loadString(
      "assets/files/Suras/${index + 1}.txt",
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
