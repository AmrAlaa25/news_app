

import 'package:news_app/core/utils/App_Assets.dart';

class  AppCategory {
  String id;
  String  englishName;
  String  arabicName;
  String image;
  AppCategory({required this.id,required this.englishName,required this.arabicName,required this.image});
  static List<AppCategory>categories=[
    AppCategory(
        id: 'general',
        englishName:'General',
        arabicName:'عام',
        image:AppAssets.generalImage),
    AppCategory(
        id: 'business',
        englishName:'Business',
        arabicName:'أعمال',
        image:AppAssets.businessImage),
    AppCategory(
        id: 'sports',
        englishName:'Sports',
        arabicName:'رياضة',
        image:AppAssets.sportImage),
    AppCategory(
        id: 'technology',
        englishName:'Technology',
        arabicName:'تكنولوجيا',
        image:AppAssets.technologyImage),
    AppCategory(
        id: 'entertainment',
         englishName:'Entertainment',
         arabicName:'ترفيه',
        image:AppAssets.entertainmentImage),
    AppCategory(
        id: 'health',
        englishName:'Health',
        arabicName:'صحة',
        image:AppAssets.healthImage),
    AppCategory(
        id: 'science',
        englishName:'Science',
        arabicName:'علوم',
        image:AppAssets.scienceImage)
  ];

}
