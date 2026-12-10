import 'package:flutter/material.dart';
import 'package:islami/core/app_size.dart';
import 'package:islami/core/app_styles.dart';
import '../../../../../core/app_assets.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  String zeker = 'سبحان الله';
  int counter = 0;
  double turns = 0;

  @override
  Widget build(BuildContext context) {
    var height = context.height;
    var width = context.width;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        spacing: height * 0.1,
        children: [
          Text(
            "سَبِّحِ اسْمَ رَبِّكَ الأعلى",
            style: AppStyles.bold36White,
          ),
          GestureDetector(
            onTap: () {
              setState(() {
                counter++;
                turns += 1 / 33;
                if (counter == 33) {
                  if (zeker == 'سبحان الله') {
                    zeker = 'الحمد لله';
                  } else if (zeker == 'الحمد لله') {
                    zeker = 'الله أكبر';
                  } else if (zeker == 'الله أكبر') {
                    zeker = 'سبحان الله';
                  } else {
                    zeker = 'سبحان الله';
                  }
                  counter = 0;
                }
              });
            },
            child: Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                AnimatedRotation(
                  turns: turns,
                  duration: Duration(milliseconds: 250),
                  child: Image.asset(AppAssets.sebhaBody),
                ),
                Positioned(
                  top: height * -0.09,
                  child: Image.asset(AppAssets.sebhaTop),
                ),
                Column(
                  spacing: 20,
                  children: [
                    Text(zeker, style: AppStyles.bold36White),
                    Text('$counter', style: AppStyles.bold36White),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
