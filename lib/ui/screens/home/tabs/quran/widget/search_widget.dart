import 'package:flutter/material.dart';

import '../../../../../../core/app_assets.dart';
import '../../../../../../core/app_color.dart';
import '../../../../../../core/app_styles.dart';

class SearchWidget extends StatelessWidget {
  final Function(String) onChanged;
  const SearchWidget({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return TextField(
        onChanged: (value) {
          onChanged(value);
        },
        keyboardType: TextInputType.name,
        style: AppStyles.bold16White,
        cursorColor: AppColor.gold,
        decoration: InputDecoration(
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(width: 2, color: AppColor.gold)
          ),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(width: 2, color: AppColor.gold)
          ),
          hintText: "Sura Name",
          hintStyle: AppStyles.bold16White,
          prefixIcon: Image.asset(AppAssets.icSearch),
        )
    );
  }

}
