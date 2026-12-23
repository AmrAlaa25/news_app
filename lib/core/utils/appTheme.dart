import 'package:material_ui/material_ui.dart';
import 'package:news_app/core/utils/App_Colors.dart';
import 'package:news_app/core/utils/App_Style.dart';
class AppTheme {
static final  ThemeData lightTheme=ThemeData(
  scaffoldBackgroundColor:AppColors.whiteColor,
  primaryColor:AppColors.whiteColor,
  dividerColor: AppColors.blackColor,
   appBarTheme:AppBarThemeData(
     backgroundColor:AppColors.whiteColor,
     iconTheme:IconThemeData(
      color:AppColors.blackColor,
     ) ,
     centerTitle:true
   ),
   drawerTheme:DrawerThemeData(
    backgroundColor:AppColors.blackColor,



   ) ,
   textTheme:TextTheme(
    bodyLarge:AppStyle.medium24black,
     bodySmall:AppStyle.medium20black,
     bodyMedium:AppStyle.bold24black,
     displayLarge:AppStyle.bold20white,
     displayMedium:AppStyle.medium20white,
     headlineLarge:AppStyle.bold16black,
     headlineMedium: AppStyle.medium14black,
     headlineSmall: AppStyle.bold16black,
      displaySmall:AppStyle.medium14white,

)


);
static final  ThemeData  darkTheme=ThemeData(
  scaffoldBackgroundColor: AppColors.blackColor,
  primaryColor:AppColors.blackColor,
  dividerColor: AppColors.whiteColor,
   appBarTheme:AppBarThemeData(
     backgroundColor:AppColors.blackColor,
       iconTheme:IconThemeData(
         color:AppColors.whiteColor,

       ) ,
       centerTitle:true
   ),
    drawerTheme:DrawerThemeData(
     backgroundColor:AppColors.blackColor,
    ) ,

   textTheme:TextTheme(
    bodyLarge:AppStyle.medium24white,
     bodySmall:AppStyle.medium20white,
     bodyMedium:AppStyle.bold24white,
     displayLarge:AppStyle.bold20black,
     displayMedium:AppStyle.medium20black,
     headlineLarge:AppStyle.bold16white,
     headlineMedium: AppStyle.medium14white,
     headlineSmall: AppStyle.bold16white,
      displaySmall:AppStyle.medium14black,

)


);
}