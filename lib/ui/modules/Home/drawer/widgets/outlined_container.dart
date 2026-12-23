
import 'package:flutter/material.dart';
import 'package:news_app/core/utils/App_Colors.dart';
import 'package:news_app/core/utils/App_Style.dart';
import 'package:news_app/core/utils/app_Size.dart';

class OutlinedContainer extends StatelessWidget {
   OutlinedContainer({super.key,required this.text,required this.item});
String text;
Widget item;
  @override
  Widget build(BuildContext context) {
    var width =context.width;
    var height = context.height;
    return  Padding(
      padding:  EdgeInsets.symmetric(horizontal:width*0.02),
      child: Container(
        height:0.065*height ,
        decoration:BoxDecoration(
            color:AppColors.blackColor ,
            borderRadius:BorderRadius.circular(16),
            border:Border.all(
              color:AppColors.whiteColor,
              width: 2,
            )
        ) ,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween ,
            children: [
              Text(text,style:AppStyle.medium20white,),
              item,
            ],

          ),
        ),
      ),
    ) ;
  }
}
