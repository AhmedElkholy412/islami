import 'package:islami/core/app_assets.dart';

class ZekerModel {
  final String name;
  final String image;

  ZekerModel({required this.name, required this.image});
}
List<ZekerModel> zekerList = [
  ZekerModel(name: 'اذكار الصباح', image: AppAssets.illustration1),
  ZekerModel(name: 'اذكار المساء', image: AppAssets.illustration2),
  ZekerModel(name: 'اذكار النوم', image: AppAssets.illustration3),
  ZekerModel(name: 'اذكار الاستيقاظ', image: AppAssets.illustration4),
  ZekerModel(name: 'اذكار قبل الصلاة', image: AppAssets.illustration5),
  ZekerModel(name: 'اذكار بعد الصلاة', image: AppAssets.illustration)
];