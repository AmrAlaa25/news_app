import 'package:flutter/material.dart';
import 'package:news_app/core/utils/App_Colors.dart';
import 'package:news_app/core/utils/App_Style.dart';
import 'package:news_app/core/utils/app_Size.dart';
class DrawerItemTitle extends StatelessWidget {
   DrawerItemTitle({super.key,required this.text,required this.icon});
 String text;
 IconData icon ;
  @override
  Widget build(BuildContext context) {
    var width = context.width;
    var height = context.height;
    return
      Padding(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.02,
          horizontal: width * 0.04,
        ),
        child: Row(
          spacing: width * 0.02,
          children: [
            Icon(
              icon,
              color: AppColors.whiteColor,
              size: 30,
            ),
            Text(text, style: AppStyle.bold20white),
          ],
        ),
      )

    ;
  }
}
