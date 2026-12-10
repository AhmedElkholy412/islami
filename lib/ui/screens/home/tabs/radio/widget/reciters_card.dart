import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../../../core/app_assets.dart';
import '../../../../../../core/app_color.dart';
import '../../../../../../core/app_styles.dart';

class RecitersCard extends StatefulWidget {
  final String name;
  const RecitersCard({super.key, required this.name});

  @override
  State<RecitersCard> createState() => _RecitersCardState();
}

class _RecitersCardState extends State<RecitersCard> {
  bool isPlay = false;
  bool isMute = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColor.gold,
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: AssetImage(
            isPlay ? AppAssets.maskGroup1 : AppAssets.maskGroup),
          fit: BoxFit.fitWidth,
          alignment: Alignment.bottomCenter,
        ),
      ),
      child: Stack(
        children: [
          Align(
            alignment: Alignment(0, -0.65),
            child: Text(
              widget.name,
              style: AppStyles.bold24Black,
            ),
          ),
          Align(
            alignment: Alignment(0.25, 0.65),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                InkWell(
                  onTap: () {
                    setState(() {
                      isPlay = !isPlay;
                    });
                  },
                  child: Icon(
                    isPlay ? CupertinoIcons.pause_fill :
                    CupertinoIcons.play_fill,
                    size: 35,
                  ),
                ),
                SizedBox(width: 30),
                InkWell(
                  onTap: () {
                    setState(() {
                      isMute = !isMute;
                    });
                  },
                  child: Icon(
                    isMute ? CupertinoIcons.volume_off :
                    CupertinoIcons.volume_up,
                    size: 35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
